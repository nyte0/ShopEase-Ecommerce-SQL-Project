
-- ==========================================
-- ShopEase E-commerce SQL Project
-- Order Status and Cancellation Analysis
-- ==========================================

USE shopease;


-- Q1. Order status summary

SELECT
    order_status,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_status;


-- Q2. Display cancelled orders

SELECT
    o.order_id,
    c.customer_name,
    o.order_date
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Cancelled';


-- Q3. Cancellation count per customer

SELECT
    c.customer_name,
    COUNT(o.order_id) AS cancelled_orders
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Cancelled'
GROUP BY c.customer_id, c.customer_name;


-- Q4. Display pending orders

SELECT
    o.order_id,
    c.customer_name,
    o.order_date
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Pending';


-- Q5. Calculate cancellation percentage

SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN order_status = 'Cancelled' THEN 1
            ELSE 0
        END
    ) AS cancelled_orders,
    ROUND(
        SUM(
            CASE
                WHEN order_status = 'Cancelled' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS cancellation_percentage
FROM orders;
