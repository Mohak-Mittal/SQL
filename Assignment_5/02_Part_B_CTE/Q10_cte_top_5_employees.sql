-- Q10. Create a CTE named TopEmployees to find the top 5 highest-paid employees using ORDER BY and LIMIT.
USE CompanyDB;
WITH TopEmployees AS (
    SELECT Emp_Name AS EmployeeName,
           Department,
           Salary
    FROM Employees
    ORDER BY Salary DESC
    LIMIT 5
)
SELECT *
FROM TopEmployees;
