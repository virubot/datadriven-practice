SELECT repo_name,
       COUNT(*) AS commit_count,
       DATE(MAX(commit_at)) AS last_commit_day
FROM repo_commits
WHERE commit_at >= DATE_SUB(
    DATE_FORMAT((SELECT MAX(commit_at) FROM repo_commits), '%Y-%m-01'),
    INTERVAL 24 MONTH
)
GROUP BY repo_name
ORDER BY commit_count DESC
LIMIT 3;
