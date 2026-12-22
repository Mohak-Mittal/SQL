-- Q13. Display all employees whose Bonus value is NULL using IS NULL.
USE CompanyDB;
SELECT *
FROM Employees
WHERE Bonus IS NULL;
