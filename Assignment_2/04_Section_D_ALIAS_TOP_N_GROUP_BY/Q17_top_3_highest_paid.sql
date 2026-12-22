-- Q17. Display the top 3 highest-paid employees using ORDER BY and LIMIT.
USE CompanyDB;
SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 3;
