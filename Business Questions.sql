#-Question 1: What is the total revenue, total number of orders, and average order value of the e-commerce business?
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS average_order_value
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id;

#-Question 2-Which product categories generate the highest revenue?--
SELECT  p.product_category_name,
ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;
#-Question 3: Which cities generate the highest number of customer orders?-
SELECT c.customer_city,COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_city
ORDER BY total_orders DESC
LIMIT 10;

#-Question 4: Which payment methods are most commonly used by customers?-
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC;

#-Question-5. Which sellers generate the highest revenue?-
SELECT s.seller_id,ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN sellers s
ON oi.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY total_revenue DESC
LIMIT 10;

#---------------
SELECT COUNT(*) AS total_orders
FROM orders;