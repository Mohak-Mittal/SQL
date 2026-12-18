-- Q20. Display name, department, and salary for salaries between 25000 and 50000.
-- Rename Emp_Name as Employee_Name and Salary as Employee_Salary.
SELECT Emp_Name AS Employee_Name,
       Department,
       Salary AS Employee_Salary
FROM Employees
WHERE Salary BETWEEN 25000 AND 50000;
