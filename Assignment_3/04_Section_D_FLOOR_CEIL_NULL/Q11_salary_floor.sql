-- Q11. Display employee salaries rounded down to the nearest whole number using FLOOR().
USE CompanyDB;
SELECT Emp_Name,
       Salary,
       FLOOR(Salary) AS Floor_Salary
FROM Employees;

-- Extra demo: FLOOR on a column that has decimals (Bonus)
SELECT Emp_Name,
       Bonus,
       FLOOR(Bonus) AS Floor_Bonus
FROM Employees
WHERE Bonus IS NOT NULL;
