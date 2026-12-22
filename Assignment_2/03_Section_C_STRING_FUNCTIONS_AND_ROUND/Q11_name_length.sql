-- Q11. Find the length of each employee's name using LENGTH().
USE CompanyDB;
SELECT Emp_Name, LENGTH(Emp_Name) AS Name_Length
FROM Employees;
