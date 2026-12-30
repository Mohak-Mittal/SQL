-- Q7. Create a view named HighSalaryEmployees displaying employees whose salary is greater than 50000.
USE CompanyDB;
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       Salary,
       Age,
       City
FROM Employees
WHERE Salary > 50000;

-- Retrieve data from the view
SELECT *
FROM HighSalaryEmployees;
