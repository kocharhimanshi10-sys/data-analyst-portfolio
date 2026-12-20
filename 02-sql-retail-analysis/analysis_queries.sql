SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.quantity * p.unit_price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

SELECT
    p.category,
    SUM(o.quantity) AS units_sold,
    SUM(o.quantity * p.unit_price) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

SELECT
    c.customer_name,
    c.city,
    SUM(o.quantity * p.unit_price) AS total_spend
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spend DESC;

SELECT
    c.customer_name,
    COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY order_count DESC;

SELECT
    c.city,
    SUM(o.quantity * p.unit_price) AS city_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY city_revenue DESC;

WITH order_totals AS (
    SELECT
        o.order_id,
        SUM(o.quantity * p.unit_price) AS order_value
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY o.order_id
)
SELECT ROUND(AVG(order_value), 2) AS avg_order_value
FROM order_totals;

SELECT
    o.order_date,
    SUM(o.quantity * p.unit_price) AS daily_revenue,
    SUM(SUM(o.quantity * p.unit_price)) OVER (ORDER BY o.order_date) AS running_total
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY o.order_date
ORDER BY o.order_date;
