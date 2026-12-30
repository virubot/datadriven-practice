SELECT 
    user_id,
    DENSE_RANK() OVER (ORDER BY age_bucket DESC NULLS LAST) AS age_rank
FROM users;
