SELECT user_id, SUM(total_amount) AS total_spend, RANK() OVER(ORDER BY SUM(total_amount) DESC) AS rnk
FROM transactions
GROUP BY user_id
ORDER BY rnk ASC
LIMIT 5
