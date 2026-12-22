-- Q2. Count the number of employees in each department using GROUP BY and COUNT().
USE CompanyDB;
SELECT Department,
       COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;
