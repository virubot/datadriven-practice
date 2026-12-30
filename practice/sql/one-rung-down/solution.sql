SELECT employee_id, emp_name, department, salary,
  DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
FROM employees
WHERE department LIKE '%Legal%'
ORDER BY rnk ASC
LIMIT 2
