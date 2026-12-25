SELECT 
    LOWER(p.page_url) AS page_url, 
    COUNT(DISTINCT u.session_id) AS unique_sessions
FROM page_views p
JOIN user_sessions u ON p.user_id = u.user_id
GROUP BY LOWER(p.page_url)
ORDER BY unique_sessions DESC;
