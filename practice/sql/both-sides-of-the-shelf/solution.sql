SELECT a.owner_id, u.username FROM users u
JOIN api_tokens a
ON u.user_id = a.owner_id
WHERE a.scope IN ('read', 'write')
GROUP BY u.user_id, u.username
HAVING COUNT(DISTINCT a.scope) = 2;
