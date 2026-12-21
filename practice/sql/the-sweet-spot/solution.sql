SELECT product_name ,price FROM products
WHERE category = 'Electronics' AND in_stock = 'true' AND rating >= 4.0
GROUP BY product_name
ORDER BY price ASC, rating DESC
