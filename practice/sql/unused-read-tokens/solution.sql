SELECT COUNT(*) AS unused_read_tokens 
FROM api_tokens
WHERE scope = 'read'
AND requests = 0;
