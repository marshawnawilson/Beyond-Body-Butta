SELECT product_name,
ROUND(SUM(quantity * unit_price), 2) AS full_price_revenue,
ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100)), 2) AS actual_revenue,
ROUND(SUM(quantity * unit_price) - SUM(quantity * unit_price * (1 - discount_pct / 100)), 2) AS revenue_lost
FROM orders GROUP BY product_name ORDER BY revenue_lost DESC;
