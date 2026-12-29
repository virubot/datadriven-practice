SELECT p.category, AVG(t.total_amount) AS avg_amount
FROM products p
JOIN transactions t ON t.product_id = p.product_id
GROUP BY category
ORDER BY avg_amount DESC
LIMIT 3
