-- Q14. Display all employees whose Bonus value is not NULL using IS NOT NULL.
USE CompanyDB;
SELECT *
FROM Employees
WHERE Bonus IS NOT NULL;
