-- Q11. Display employees in IT, HR, or Sales using IN.
SELECT *
FROM Employees
WHERE Department IN ('IT', 'HR', 'Sales');
