
-- QUERY 1: INNER JOIN
-- Display Orders with Customer Details

SELECT
    o.order_id,
    o.order_date,
    c.customer_id,
    c.customer_name,
    c.segment,
    o.sales,
    o.profit
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
LIMIT 20;


-- QUERY 2: INNER JOIN
-- Display Orders with Product Details

SELECT
    o.order_id,
    o.order_date,
    o.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    o.sales,
    o.quantity,
    o.profit
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id
LIMIT 20;



-- QUERY 3: LEFT JOIN
-- Display All Customers and Their Orders

SELECT
    c.customer_id,
    c.customer_name,
    c.segment,
    COUNT(o.order_id) AS total_orders,
    ROUND(COALESCE(SUM(o.sales), 0), 2) AS total_sales
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.segment
ORDER BY total_sales DESC;



-- QUERY 4: LEFT JOIN
-- Display All Products and Their Sales

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    COUNT(o.row_id) AS total_orders,
    ROUND(COALESCE(SUM(o.sales), 0), 2) AS total_sales,
    ROUND(COALESCE(SUM(o.profit), 0), 2) AS total_profit
FROM products p
LEFT JOIN orders o
ON p.product_id = o.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category
ORDER BY total_sales DESC;



-- QUERY 5: GROUP BY
-- Calculate Revenue and Profit by Category

SELECT
    p.category,
    ROUND(SUM(o.sales), 2) AS total_revenue,
    ROUND(SUM(o.profit), 2) AS total_profit,
    SUM(o.quantity) AS total_quantity
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;



-- QUERY 6: GROUP BY
-- Calculate Monthly Revenue

SELECT
    strftime(
        '%Y-%m',
        substr(order_date, 7, 4) || '-' ||
        substr(order_date, 1, 2) || '-' ||
        substr(order_date, 4, 2)
    ) AS order_month,
    ROUND(SUM(sales), 2) AS monthly_revenue,
    ROUND(SUM(profit), 2) AS monthly_profit
FROM orders
GROUP BY order_month
ORDER BY order_month;



-- QUERY 7: GROUP BY + HAVING
-- Categories with Profit Above 10000

SELECT
    p.category,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category
HAVING SUM(o.profit) > 10000
ORDER BY total_profit DESC;



-- QUERY 8: GROUP BY + HAVING
-- Customers with Multiple Orders

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(o.sales), 2) AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;



-- QUERY 9: SUBQUERY
-- Top 5 Customers by Total Profit

SELECT
    c.customer_id,
    c.customer_name,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_profit DESC
LIMIT 5;



-- QUERY 10: SUBQUERY
-- Products with Above-Average Sales

SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(o.sales), 2) AS total_sales
FROM products p
INNER JOIN orders o
ON p.product_id = o.product_id
GROUP BY
    p.product_id,
    p.product_name
HAVING SUM(o.sales) > (
    SELECT AVG(product_sales)
    FROM (
        SELECT SUM(sales) AS product_sales
        FROM orders
        GROUP BY product_id
    )
)
ORDER BY total_sales DESC;



-- QUERY 11: CASE STATEMENT
-- Classify Orders by Profit and Loss

SELECT
    order_id,
    sales,
    profit,
    CASE
        WHEN profit > 0 THEN 'Profit'
        WHEN profit < 0 THEN 'Loss'
        ELSE 'No Profit No Loss'
    END AS profit_status
FROM orders
ORDER BY profit DESC
LIMIT 50;



-- QUERY 12: CASE + GROUP BY
-- Identify Products Sold at a Loss

SELECT
    p.product_id,
    p.product_name,
    p.category,
    ROUND(SUM(o.sales), 2) AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit,

    CASE
        WHEN SUM(o.profit) < 0 THEN 'Sold at a Loss'
        WHEN SUM(o.profit) > 0 THEN 'Sold at a Profit'
        ELSE 'Break Even'
    END AS product_status

FROM products p

INNER JOIN orders o
ON p.product_id = o.product_id

GROUP BY
    p.product_id,
    p.product_name,
    p.category

HAVING SUM(o.profit) < 0

ORDER BY total_profit ASC;

