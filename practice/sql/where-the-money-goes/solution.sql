SELECT *
FROM (
    SELECT DISTINCT ON (provider)
        LOWER(provider),
        svc_name AS top_service,
        SUM(amount) AS total_spend
    FROM cloud_costs
    GROUP BY provider, svc_name
    ORDER BY provider, total_spend DESC
) sub
ORDER BY total_spend DESC
LIMIT 3
