-- Q15. Display department-wise total salary in descending order of total salary using GROUP BY and ORDER BY.
USE CompanyDB;
SELECT Department,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department
ORDER BY Total_Salary DESC;
