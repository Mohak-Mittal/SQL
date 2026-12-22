-- Q19. Find the total salary paid in each department using SUM() and GROUP BY.
USE CompanyDB;
SELECT Department,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department;
