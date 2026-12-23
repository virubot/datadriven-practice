SELECT event_type, COUNT(*) AS event_count FROM event_data
WHERE 'mobile' = ANY(tags)
GROUP BY event_type
