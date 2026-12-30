-- Q2. Display employee names, departments, and salaries along with the total salary of all employees using SUM() OVER().
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       SUM(Salary) OVER() AS Total_Salary
FROM Employees;
