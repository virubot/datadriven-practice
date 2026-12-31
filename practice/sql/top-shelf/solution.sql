SELECT 
    category,
    product_name,
    rating
FROM (
    SELECT DISTINCT ON (category)
        category,
        product_name,
        rating 
    FROM products
    WHERE rating IS NOT NULL
    ORDER BY category, rating ASC, price DESC
) sub
ORDER BY rating DESC
LIMIT 3;
