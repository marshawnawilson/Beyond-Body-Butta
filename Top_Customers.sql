SELECT customer_id, customer_name, customer_state,
COUNT(order_id) AS total_orders,
ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100)), 2) AS lifetime_value
FROM orders GROUP BY customer_id, customer_name, customer_state
ORDER BY lifetime_value DESC LIMIT 10;
