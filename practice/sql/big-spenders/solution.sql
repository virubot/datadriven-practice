SELECT user_id,
       SUM(total_amount) AS lifetime_spend,
       COUNT(*) AS tx_count
FROM transactions
WHERE total_amount > 0
GROUP BY user_id
HAVING COUNT(*) >= 13
ORDER BY lifetime_spend DESC;
