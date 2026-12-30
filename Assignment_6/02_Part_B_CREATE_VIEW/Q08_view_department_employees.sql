-- Q8. Create a view named DepartmentEmployees displaying EmployeeName, Department, and Salary for all employees.
USE CompanyDB;
CREATE OR REPLACE VIEW DepartmentEmployees AS
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary
FROM Employees;

-- Retrieve data from the view
SELECT *
FROM DepartmentEmployees;
