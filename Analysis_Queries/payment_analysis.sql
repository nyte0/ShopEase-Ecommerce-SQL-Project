
-- ==========================================
-- ShopEase E-commerce SQL Project
-- Payment Analysis
-- ==========================================

USE shopease;


-- Q1. Number of payments by payment method

SELECT
    payment_method,
    COUNT(payment_id) AS total_payments
FROM payments
GROUP BY payment_method;


-- Q2. Number of payments by payment status

SELECT
    payment_status,
    COUNT(payment_id) AS total_payments
FROM payments
GROUP BY payment_status;


-- Q3. Total revenue from successful payments
-- Replace 'Successful' if your actual status is different.

SELECT
    SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Successful';


-- Q4. Customer payment history

SELECT
    c.customer_name,
    o.order_id,
    p.payment_method,
    p.payment_status,
    p.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN payments p
    ON o.order_id = p.order_id;


-- Q5. Highest individual successful payment

SELECT
    c.customer_name,
    p.amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'Successful'
ORDER BY p.amount DESC
LIMIT 1;
