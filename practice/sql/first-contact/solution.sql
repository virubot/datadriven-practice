WITH first_calls AS (
    SELECT 
        RTRIM(TRIM(endpoint), '/') AS endpoint,
        latency,
        ROW_NUMBER() OVER (
            PARTITION BY user_id, RTRIM(TRIM(endpoint), '/') 
            ORDER BY call_time ASC
        ) AS rn
    FROM api_calls
    WHERE user_id IS NOT NULL
)
SELECT 
    endpoint, 
    ROUND(AVG(latency), 2) AS avg_initial_call_latency
FROM first_calls
WHERE rn = 1
GROUP BY endpoint
ORDER BY avg_initial_call_latency DESC;
