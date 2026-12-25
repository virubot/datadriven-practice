SELECT 
    p.category, 
    COUNT(DISTINCT p.product_id) AS items_sold, 
    SUM(t.total_amount) AS total_revenue
FROM products p
JOIN transactions t ON p.product_id = t.product_id
WHERE p.in_stock = TRUE
GROUP BY p.category
ORDER BY total_revenue DESC;
