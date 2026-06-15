SELECT
    customer_state,
    COUNT(order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100)), 2) AS state_revenue
FROM orders
GROUP BY customer_state
HAVING total_orders >= 5
ORDER BY state_revenue DESC;
