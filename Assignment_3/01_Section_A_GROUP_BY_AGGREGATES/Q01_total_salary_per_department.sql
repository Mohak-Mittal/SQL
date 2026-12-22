-- Q1. Display the total salary of employees department-wise using GROUP BY.
USE CompanyDB;
SELECT Department,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department;
