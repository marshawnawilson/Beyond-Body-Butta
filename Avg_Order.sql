SELECT category, COUNT(order_id) AS total_orders,
ROUND(AVG(quantity * unit_price * (1 - discount_pct / 100)), 2) AS avg_order_value
FROM orders GROUP BY category ORDER BY avg_order_value DESC;
