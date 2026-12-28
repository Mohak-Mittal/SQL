-- Q9. Create a CTE named YoungEmployees to display employees whose age is below 30. Display their names, ages, and departments.
USE CompanyDB;
WITH YoungEmployees AS (
    SELECT Emp_Name AS EmployeeName,
           Age,
           Department
    FROM Employees
    WHERE Age < 30
)
SELECT *
FROM YoungEmployees;
