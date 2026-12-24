SELECT * FROM server_logs
WHERE log_level LIKE '%WARN%'
AND message LIKE '%timeout%'
