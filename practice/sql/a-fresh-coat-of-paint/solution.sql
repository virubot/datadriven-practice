SELECT LOWER(page_url), COUNT(*) AS view_count FROM page_views
GROUP BY LOWER(page_url)
ORDER BY view_count
