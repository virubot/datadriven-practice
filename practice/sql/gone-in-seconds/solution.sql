SELECT session_id, user_id, session_duration_sec FROM user_sessions
WHERE session_duration_sec < 100
 AND SUBSTRING(CAST(session_start AS VARCHAR), 1, 4) = '2026';
