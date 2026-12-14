
-- ==========================================
-- ShopEase E-commerce SQL Project
-- Advanced SQL Analysis
-- ==========================================

USE shopease;


-- Q1. Products with more than 5 units sold (CTE)

WITH product_sales AS (
    SELECT
        product_id,
        SUM(quantity) AS total_quantity
    FROM order_items
    GROUP BY product_id
)
SELECT
    p.product_name,
    ps.total_quantity
FROM product_sales ps
INNER JOIN products p
    ON ps.product_id = p.product_id
WHERE ps.total_quantity > 5;


-- Q2. Products with revenue greater than 10000 (CTE)

WITH product_revenue AS (
    SELECT
        product_id,
        SUM(quantity * unit_price) AS total_revenue
    FROM order_items
    GROUP BY product_id
)
SELECT
    p.product_name,
    pr.total_revenue
FROM product_revenue pr
INNER JOIN products p
    ON pr.product_id = p.product_id
WHERE pr.total_revenue > 10000;


-- Q3. Orders worth more than 20000 (CTE)

WITH order_totals AS (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS total_order_value
    FROM order_items
    GROUP BY order_id
)
SELECT
    order_id,
    total_order_value
FROM order_totals
WHERE total_order_value > 20000;


-- Q4. Products priced above average (Subquery)

SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- Q5. Rank products by total revenue (CTE + Window Function)

WITH product_revenue AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    INNER JOIN order_items oi
        ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT
    product_name,
    revenue,
    RANK() OVER (ORDER BY revenue DESC) AS sales_rank
FROM product_revenue;
