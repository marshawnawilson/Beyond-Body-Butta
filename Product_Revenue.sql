SELECT
    product_name,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100)), 2) AS total_revenue
FROM orders
GROUP BY product_name
ORDER BY total_revenue DESC;
