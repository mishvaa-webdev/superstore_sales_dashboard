-- SQL JOINS, GROUP BY AND SUBQUERIES | SQLite

-- 1. INNER JOIN: order and customer details
SELECT o.order_id, o.order_date, c.customer_id, c.customer_name, c.segment, o.sales, o.profit
FROM orders o INNER JOIN customers c ON o.customer_id=c.customer_id LIMIT 20;

-- 2. INNER JOIN: order and product details
SELECT o.order_id, o.order_date, o.product_id, p.product_name, p.category, p.sub_category, o.sales, o.quantity, o.profit
FROM orders o INNER JOIN products p ON o.product_id=p.product_id LIMIT 20;

-- 3. LEFT JOIN: includes TEST-NO-ORDER customer with zero orders
SELECT c.customer_id, c.customer_name, c.segment, COUNT(o.order_id) AS total_orders,
 ROUND(COALESCE(SUM(o.sales),0),2) AS total_sales
FROM customers c LEFT JOIN orders o ON c.customer_id=o.customer_id
GROUP BY c.customer_id,c.customer_name,c.segment
ORDER BY total_orders ASC,total_sales DESC;

-- 4. LEFT JOIN: all products and their sales
SELECT p.product_id,p.product_name,p.category,p.sub_category,COUNT(o.row_id) AS order_lines,
 ROUND(COALESCE(SUM(o.sales),0),2) AS total_sales,ROUND(COALESCE(SUM(o.profit),0),2) AS total_profit
FROM products p LEFT JOIN orders o ON p.product_id=o.product_id
GROUP BY p.product_id,p.product_name,p.category,p.sub_category ORDER BY total_sales DESC;

-- 5. GROUP BY: revenue and profit by category
SELECT p.category,ROUND(SUM(o.sales),2) AS total_revenue,ROUND(SUM(o.profit),2) AS total_profit,SUM(o.quantity) AS total_quantity
FROM orders o INNER JOIN products p ON o.product_id=p.product_id
GROUP BY p.category ORDER BY total_revenue DESC;

-- 6. GROUP BY: monthly revenue using normalised ISO date YYYY-MM-DD
SELECT substr(order_date,1,7) AS order_month,ROUND(SUM(sales),2) AS monthly_revenue,
 ROUND(SUM(profit),2) AS monthly_profit
FROM orders GROUP BY substr(order_date,1,7) ORDER BY order_month;

-- 7. GROUP BY + HAVING: categories with profit above 10,000
SELECT p.category,ROUND(SUM(o.profit),2) AS total_profit
FROM orders o INNER JOIN products p ON o.product_id=p.product_id
GROUP BY p.category HAVING SUM(o.profit)>10000 ORDER BY total_profit DESC;

-- 8. GROUP BY + HAVING: customers with multiple orders
SELECT c.customer_id,c.customer_name,COUNT(DISTINCT o.order_id) AS total_orders,
 ROUND(SUM(o.sales),2) AS total_sales,ROUND(SUM(o.profit),2) AS total_profit
FROM customers c INNER JOIN orders o ON c.customer_id=o.customer_id
GROUP BY c.customer_id,c.customer_name HAVING COUNT(DISTINCT o.order_id)>1
ORDER BY total_orders DESC;

-- 9. SUBQUERY: top five customers by total profit
SELECT customer_id,customer_name,ROUND(total_profit,2) AS total_profit
FROM (SELECT c.customer_id,c.customer_name,SUM(o.profit) AS total_profit
      FROM customers c INNER JOIN orders o ON c.customer_id=o.customer_id
      GROUP BY c.customer_id,c.customer_name) customer_profit
ORDER BY total_profit DESC LIMIT 5;

-- 10. SUBQUERY: products with above-average sales
SELECT p.product_id,p.product_name,ROUND(SUM(o.sales),2) AS total_sales
FROM products p INNER JOIN orders o ON p.product_id=o.product_id
GROUP BY p.product_id,p.product_name
HAVING SUM(o.sales)>(SELECT AVG(product_sales) FROM
 (SELECT SUM(sales) AS product_sales FROM orders GROUP BY product_id))
ORDER BY total_sales DESC;

-- 11. CASE: classify order lines by profit/loss
SELECT order_id,sales,profit,
 CASE WHEN profit>0 THEN 'Profit' WHEN profit<0 THEN 'Loss' ELSE 'No Profit No Loss' END AS profit_status
FROM orders ORDER BY profit DESC LIMIT 50;

-- 12. CASE + GROUP BY + HAVING: products sold at a loss
SELECT p.product_id,p.product_name,p.category,ROUND(SUM(o.sales),2) AS total_sales,
 ROUND(SUM(o.profit),2) AS total_profit,
 CASE WHEN SUM(o.profit)<0 THEN 'Sold at a Loss' WHEN SUM(o.profit)>0 THEN 'Sold at a Profit' ELSE 'Break Even' END AS product_status
FROM products p INNER JOIN orders o ON p.product_id=o.product_id
GROUP BY p.product_id,p.product_name,p.category HAVING SUM(o.profit)<0 ORDER BY total_profit ASC;

-- 13. DATA QUALITY: product IDs associated with multiple distinct names
SELECT "Product ID" AS product_id,COUNT(DISTINCT "Product Name") AS distinct_names,
 GROUP_CONCAT(DISTINCT "Product Name") AS product_names
FROM sales GROUP BY "Product ID"
HAVING COUNT(DISTINCT "Product Name")>1 ORDER BY distinct_names DESC,product_id;

-- 14. COMBINED FILTER: West region, 2017, sales above 500
SELECT order_id,order_date,region,sales,profit FROM orders
WHERE region='West' AND substr(order_date,1,4)='2017' AND sales>500
ORDER BY sales DESC;
