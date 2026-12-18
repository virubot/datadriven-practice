SELECT LOWER(status) AS status,
       COUNT(*) AS check_count
FROM svc_health
WHERE svc_name = 'auth-svc'
GROUP BY LOWER(status)
ORDER BY status;
