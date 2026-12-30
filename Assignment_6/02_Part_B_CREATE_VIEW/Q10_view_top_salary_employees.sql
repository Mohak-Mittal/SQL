-- Q10. Create a view named TopSalaryEmployees displaying EmployeeID, EmployeeName, Department, and Salary for employees earning more than 70000.
USE CompanyDB;
CREATE OR REPLACE VIEW TopSalaryEmployees AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       Salary
FROM Employees
WHERE Salary > 70000;

-- Retrieve data from the view
SELECT *
FROM TopSalaryEmployees;
