-- Q3. Calculate the average salary department-wise using AVG() OVER(PARTITION BY Department).
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       ROUND(AVG(Salary) OVER(PARTITION BY Department), 2) AS Department_Avg_Salary
FROM Employees
ORDER BY Department;
