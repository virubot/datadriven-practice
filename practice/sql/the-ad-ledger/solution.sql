SELECT SUM(revenue) AS total_revenue FROM ad_impressions
WHERE impression_time >= '2024-04-01' 
  AND impression_time < '2024-07-01'
