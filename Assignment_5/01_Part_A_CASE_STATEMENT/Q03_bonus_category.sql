-- Q3. Use CASE to assign a bonus category: above 60000 = 20% Bonus, between 40000 and 60000 = 10% Bonus, below 40000 = 5% Bonus.
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Salary,
       CASE
           WHEN Salary > 60000 THEN '20% Bonus'
           WHEN Salary BETWEEN 40000 AND 60000 THEN '10% Bonus'
           ELSE '5% Bonus'
       END AS Bonus_Category
FROM Employees;
