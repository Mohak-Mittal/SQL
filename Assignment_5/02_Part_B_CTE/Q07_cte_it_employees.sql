-- Q7. Create a CTE named ITEmployees to display employees working in the IT department.
USE CompanyDB;
WITH ITEmployees AS (
    SELECT Emp_ID AS EmployeeID,
           Emp_Name AS EmployeeName,
           Department,
           Salary,
           Age,
           City,
           JoiningDate
    FROM Employees
    WHERE Department = 'IT'
)
SELECT *
FROM ITEmployees;
