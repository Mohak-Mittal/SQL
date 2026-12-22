-- Q4. Display department-wise maximum and minimum salaries using MAX() and MIN().
USE CompanyDB;
SELECT Department,
       MAX(Salary) AS Maximum_Salary,
       MIN(Salary) AS Minimum_Salary
FROM Employees
GROUP BY Department;
