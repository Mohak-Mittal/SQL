-- Q9. Create a view named SeniorEmployees displaying employees whose age is greater than 40.
USE CompanyDB;
-- Note: the oldest employee in the table is 36, so this view is created
-- correctly but returns 0 rows (the column headings still appear).
CREATE OR REPLACE VIEW SeniorEmployees AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       Salary,
       Age,
       City
FROM Employees
WHERE Age > 40;

-- Retrieve data from the view
SELECT *
FROM SeniorEmployees;
