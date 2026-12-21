SELECT * FROM content_items
WHERE title NOT LIKE '%[DRAFT]%'
OR title IS NULL
