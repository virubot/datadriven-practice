SELECT COUNT(*) AS signup_count 
FROM users
WHERE YEAR(signup_date) = '2025'
