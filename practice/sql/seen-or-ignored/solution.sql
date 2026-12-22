SELECT platform, ROUND(100.0*SUM(CASE WHEN opened = 1 THEN 1 ELSE 0 END)/COUNT(*), 1) AS open_rate_pct
FROM push_notifs
GROUP BY platform
ORDER BY open_rate_pct DESC
