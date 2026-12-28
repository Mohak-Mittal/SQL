-- Q6. Create a CTE named HighSalary to display employees earning more than 50000.
USE CompanyDB;
WITH HighSalary AS (
    SELECT Emp_ID AS EmployeeID,
           Emp_Name AS EmployeeName,
           Department,
           Salary,
           Age,
           City,
           JoiningDate
    FROM Employees
    WHERE Salary > 50000
)
SELECT *
FROM HighSalary;
