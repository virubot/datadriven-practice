SELECT 
    c.channel,
    c.content,
    e.severity
FROM chat_msgs c
JOIN err_tracks e 
    ON DATE_TRUNC('month', c.sent_at) = DATE_TRUNC('month', e.first_at)
WHERE 
    c.content ILIKE '%latency%'
    OR c.content ILIKE '%down%'
    OR c.content ILIKE '%back%'
    OR c.content ILIKE '%pipeline%';
