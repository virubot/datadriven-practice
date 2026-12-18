SELECT region, COUNT(*) AS order_count FROM orders
WHERE region = 'MEA'
GROUP BY region
