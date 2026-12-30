-- Q6. Create a view named EmployeeDetails displaying EmployeeID, EmployeeName, Department, and City.
USE CompanyDB;
CREATE OR REPLACE VIEW EmployeeDetails AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       City
FROM Employees;

-- Retrieve data from the view
SELECT *
FROM EmployeeDetails;
