-- Q15. Display employee salaries rounded to the nearest whole number using ROUND().
USE CompanyDB;
SELECT Emp_Name,
       Salary,
       ROUND(Salary) AS Rounded_Salary
FROM Employees;

-- Extra demo: ROUND on a value that has decimals (salary after a 7.5% hike)
SELECT Emp_Name,
       Salary * 1.075         AS Salary_After_Hike,
       ROUND(Salary * 1.075)  AS Rounded_Salary_After_Hike
FROM Employees;
