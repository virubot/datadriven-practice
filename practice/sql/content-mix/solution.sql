SELECT content_type, COUNT(*) AS item_count, AVG(duration_seconds) AS avg_duration,
ROUND(
    100.0 * SUM(CASE WHEN duration_seconds IS NULL OR creator_id IS NULL THEN 1 ELSE 0 END) / COUNT(*), 
    1
) AS incomplete_pct
FROM content_items
GROUP BY content_type
ORDER BY avg_duration DESC
