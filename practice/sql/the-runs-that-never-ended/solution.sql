SELECT mdl_name, AVG(accuracy) AS avg_accuracy,
ROUND(100.0 * COUNT(accuracy) / COUNT(*), 1) AS completion_rate
 FROM ml_models
GROUP BY mdl_name
