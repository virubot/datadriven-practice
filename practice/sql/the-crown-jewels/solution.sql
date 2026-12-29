SELECT p.product_name, SUM(t.total_amount) AS total_revenue
FROM products p
JOIN transactions t ON t.product_id = p.product_id
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5
