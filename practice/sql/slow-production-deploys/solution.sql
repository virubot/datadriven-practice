SELECT svc_name, version, dur_secs, deploy_at
FROM deploy_logs
WHERE env_name = 'production'
AND dur_secs > 150
ORDER BY dur_secs DESC
