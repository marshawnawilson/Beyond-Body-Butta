SELECT product_name, COUNT(order_id) AS total_orders,
SUM(CASE WHEN return_flag = 'Y' THEN 1 ELSE 0 END) AS total_returns,
ROUND(SUM(CASE WHEN return_flag = 'Y' THEN 1 ELSE 0 END) / COUNT(order_id) * 100, 1) AS return_rate_pct
FROM orders GROUP BY product_name ORDER BY return_rate_pct DESC;
