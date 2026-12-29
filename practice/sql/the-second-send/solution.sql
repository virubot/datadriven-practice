SELECT msg_id, LOWER(topic), part_key, payload, produced, consumer FROM stream_msgs
WHERE LOWER(topic) = 'user-events' 
AND consumer IS NOT NULL
