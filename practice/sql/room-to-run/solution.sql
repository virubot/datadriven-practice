SELECT 
    job_name,
    RANK() OVER (ORDER BY SUM(rows_done) DESC) AS rnk
FROM batch_jobs
GROUP BY job_name
ORDER BY rnk ASC
LIMIT 5;
