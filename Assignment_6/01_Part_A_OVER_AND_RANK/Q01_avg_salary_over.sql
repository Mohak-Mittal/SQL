-- Q1. Display all employee names, departments, and salaries along with the average salary of all employees using AVG() OVER().
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       ROUND(AVG(Salary) OVER(), 2) AS Average_Salary
FROM Employees;
