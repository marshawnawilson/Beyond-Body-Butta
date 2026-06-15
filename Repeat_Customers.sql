SELECT a.customer_id, a.customer_name,
MIN(a.order_date) AS first_order, MAX(b.order_date) AS latest_order,
DATEDIFF(MAX(b.order_date), MIN(a.order_date)) AS days_between,
COUNT(DISTINCT a.order_id) AS total_orders
FROM orders a JOIN orders b ON a.customer_id = b.customer_id
GROUP BY a.customer_id, a.customer_name
HAVING total_orders > 1 ORDER BY days_between DESC;
