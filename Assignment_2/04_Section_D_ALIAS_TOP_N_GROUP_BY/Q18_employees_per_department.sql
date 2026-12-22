-- Q18. Find the total number of employees in each department using COUNT() and GROUP BY.
USE CompanyDB;
SELECT Department,
       COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;
