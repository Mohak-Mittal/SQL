-- Q12. Display employee salaries rounded up to the nearest whole number using CEIL().
USE CompanyDB;
SELECT Emp_Name,
       Salary,
       CEIL(Salary) AS Ceil_Salary
FROM Employees;

-- Extra demo: CEIL on a column that has decimals (Bonus)
SELECT Emp_Name,
       Bonus,
       CEIL(Bonus) AS Ceil_Bonus
FROM Employees
WHERE Bonus IS NOT NULL;
