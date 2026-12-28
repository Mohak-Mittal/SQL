-- Q1. Display employee names and salaries. Use CASE to categorize employees: above 50000 = High Salary, between 30000 and 50000 = Medium Salary, below 30000 = Low Salary.
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Salary,
       CASE
           WHEN Salary > 50000 THEN 'High Salary'
           WHEN Salary BETWEEN 30000 AND 50000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS Salary_Category
FROM Employees;
