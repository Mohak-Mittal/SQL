-- Q9. Display employees who do not belong to IT.
SELECT *
FROM Employees
WHERE NOT Department = 'IT';
