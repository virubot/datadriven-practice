SELECT svc_name, COUNT(*) AS deploy_count FROM deploy_logs

GROUP BY svc_name
ORDER BY deploy_count DESC
