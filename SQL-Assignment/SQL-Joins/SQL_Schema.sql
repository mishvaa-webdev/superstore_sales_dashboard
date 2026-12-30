PRAGMA foreign_keys = ON;

-- Rebuild tables; source table "sales" must already exist.
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
 customer_id TEXT PRIMARY KEY, customer_name TEXT, segment TEXT
);
INSERT INTO customers
SELECT "Customer ID", MIN("Customer Name"), MIN(Segment)
FROM sales GROUP BY "Customer ID";

-- Test parent row with no matching order, for LEFT JOIN demonstration.
INSERT INTO customers(customer_id, customer_name, segment)
VALUES ('TEST-NO-ORDER', 'Test Customer - No Orders', 'Test')
ON CONFLICT(customer_id) DO NOTHING;

-- Audit conflicting Product ID/name pairs before canonicalising.
SELECT "Product ID" AS product_id,
 COUNT(DISTINCT "Product Name") AS distinct_product_names,
 GROUP_CONCAT(DISTINCT "Product Name") AS product_names
FROM sales GROUP BY "Product ID"
HAVING COUNT(DISTINCT "Product Name") > 1
ORDER BY distinct_product_names DESC, product_id;

CREATE TABLE products (
 product_id TEXT PRIMARY KEY, product_name TEXT, category TEXT, sub_category TEXT
);
-- MIN gives a deterministic label; inspect the audit output above for conflicts.
INSERT INTO products
SELECT "Product ID", MIN("Product Name"), MIN(Category), MIN("Sub-Category")
FROM sales GROUP BY "Product ID";

CREATE TABLE orders (
 row_id INTEGER PRIMARY KEY, order_id TEXT, order_date TEXT, ship_date TEXT,
 ship_mode TEXT, customer_id TEXT, product_id TEXT, region TEXT,
 sales REAL, quantity INTEGER, discount REAL, profit REAL,
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- Convert mixed DD-MM-YYYY / MM-DD-YYYY strings to ISO YYYY-MM-DD.
-- When both first and second parts are <=12, assume MM-DD-YYYY,
-- matching the standard source Superstore convention.
INSERT INTO orders
SELECT
 "Row ID", "Order ID",
 CASE WHEN CAST(substr("Order Date",1,2) AS INTEGER) > 12
      THEN substr("Order Date",7,4)||'-'||substr("Order Date",4,2)||'-'||substr("Order Date",1,2)
      ELSE substr("Order Date",7,4)||'-'||substr("Order Date",1,2)||'-'||substr("Order Date",4,2) END,
 CASE WHEN CAST(substr("Ship Date",1,2) AS INTEGER) > 12
      THEN substr("Ship Date",7,4)||'-'||substr("Ship Date",4,2)||'-'||substr("Ship Date",1,2)
      ELSE substr("Ship Date",7,4)||'-'||substr("Ship Date",1,2)||'-'||substr("Ship Date",4,2) END,
 "Ship Mode", "Customer ID", "Product ID", Region, Sales, Quantity, Discount, Profit
FROM sales;

-- Any rows returned here need manual date-format review.
SELECT order_date, COUNT(*) AS rows_count
FROM orders
WHERE order_date NOT GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]'
GROUP BY order_date;

SELECT 'Customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL SELECT 'Products', COUNT(*) FROM products
UNION ALL SELECT 'Orders', COUNT(*) FROM orders;

PRAGMA foreign_key_check;
