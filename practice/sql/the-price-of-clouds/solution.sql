SELECT category, SUM(amount) AS totapl_amount FROM cost_allocs
GROUP BY category
ORDER BY category ASC
