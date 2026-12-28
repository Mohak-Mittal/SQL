-- Q5. Use CASE to display employee performance categories based on salary: above 70000 = Excellent, between 40000 and 70000 = Good, below 40000 = Average.
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Salary,
       CASE
           WHEN Salary > 70000 THEN 'Excellent'
           WHEN Salary BETWEEN 40000 AND 70000 THEN 'Good'
           ELSE 'Average'
       END AS Performance_Category
FROM Employees;
