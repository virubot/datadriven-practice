SELECT u.age_bucket, SUM(a.revenue) AS total_revenue FROM users u
JOIN ad_impressions a ON u.user_id = a.user_id
WHERE age_bucket IS NOT NULL
GROUP BY age_bucket
ORDER BY total_revenue DESC
