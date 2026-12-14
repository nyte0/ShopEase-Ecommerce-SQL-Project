
-- ==========================================
-- ShopEase E-commerce SQL Project
-- Customer and Order Analysis
-- ==========================================

USE shopease;

-- Q1. Total orders placed by each customer

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- Q2. Customers who placed more than 2 orders

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 2;


-- Q3. Display all delivered orders

SELECT
    o.order_id,
    c.customer_name,
    o.order_status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered';


-- Q4. Most recent order date for each customer

SELECT
    c.customer_name,
    MAX(o.order_date) AS most_recent_order
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY most_recent_order DESC;
