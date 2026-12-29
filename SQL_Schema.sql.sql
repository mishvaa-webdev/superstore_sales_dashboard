
PRAGMA foreign_keys = ON;

-- =====================================
-- SQL JOINS ASSIGNMENT
-- CREATE THREE TABLES
-- =====================================

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;


-- 1. CUSTOMERS TABLE

CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT,
    segment TEXT
);

INSERT INTO customers
SELECT
    "Customer ID",
    MAX("Customer Name"),
    MAX(Segment)
FROM sales
GROUP BY "Customer ID";


-- 2. PRODUCTS TABLE

CREATE TABLE products (
    product_id TEXT PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    sub_category TEXT
);

INSERT INTO products
SELECT
    "Product ID",
    MAX("Product Name"),
    MAX(Category),
    MAX("Sub-Category")
FROM sales
GROUP BY "Product ID";


-- 3. ORDERS TABLE

CREATE TABLE orders (
    row_id INTEGER PRIMARY KEY,
    order_id TEXT,
    order_date TEXT,
    ship_date TEXT,
    ship_mode TEXT,
    customer_id TEXT,
    product_id TEXT,
    sales REAL,
    quantity INTEGER,
    discount REAL,
    profit REAL,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

INSERT INTO orders
SELECT
    "Row ID",
    "Order ID",
    "Order Date",
    "Ship Date",
    "Ship Mode",
    "Customer ID",
    "Product ID",
    Sales,
    Quantity,
    Discount,
    Profit
FROM sales;


-- =====================================
-- VERIFY ALL THREE TABLES
-- =====================================

SELECT 'Customers' AS Table_Name,
       COUNT(*) AS Total_Records
FROM customers

UNION ALL

SELECT 'Products', COUNT(*)
FROM products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM orders;


-- CHECK FOREIGN KEY VALIDATION

PRAGMA foreign_key_check;

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records FROM customers
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders;
