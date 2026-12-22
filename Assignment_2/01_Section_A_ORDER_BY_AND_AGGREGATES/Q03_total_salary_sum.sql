-- Q3. Find the total salary of all employees using SUM().
USE CompanyDB;
SELECT SUM(Salary) AS Total_Salary
FROM Employees;
