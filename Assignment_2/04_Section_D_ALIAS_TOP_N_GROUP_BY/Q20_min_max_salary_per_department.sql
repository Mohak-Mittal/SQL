-- Q20. Display the minimum and maximum salary of employees in each department using MIN(), MAX(), and GROUP BY.
USE CompanyDB;
SELECT Department,
       MIN(Salary) AS Minimum_Salary,
       MAX(Salary) AS Maximum_Salary
FROM Employees
GROUP BY Department;
