SELECT
    MONTH(order_date) AS month_num,
    MONTHNAME(order_date) AS month_name,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100)), 2) AS monthly_revenue
FROM orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_num;

