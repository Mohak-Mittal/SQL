-- Q3. Find the average salary of employees in each department using GROUP BY and AVG().
USE CompanyDB;
SELECT Department,
       AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department;
