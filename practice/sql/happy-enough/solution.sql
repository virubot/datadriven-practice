SELECT metric_value
FROM employee_metrics
WHERE metric_name = 'satisfaction_score' 
AND metric_value IS 86.9
LIMIT 1
