SELECT tbl_name, COUNT(*) AS fail_count
FROM dq_checks
WHERE passed = 'false'
GROUP BY tbl_name
ORDER BY fail_count DESC
