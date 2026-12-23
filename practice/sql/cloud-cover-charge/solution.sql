SELECT
    DATE_FORMAT(bill_date, '%Y-%m') AS month,
    SUM(CASE WHEN LOWER(provider) = 'aws' THEN amount ELSE 0 END) AS aws,
    SUM(CASE WHEN LOWER(provider) = 'gcp' THEN amount ELSE 0 END) AS gcp,
    SUM(CASE WHEN LOWER(provider) = 'azure' THEN amount ELSE 0 END) AS azure
FROM cloud_costs
GROUP BY DATE_FORMAT(bill_date, '%Y-%m')
ORDER BY month ASC;
