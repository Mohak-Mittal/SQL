-- Q4. Assign a rank to all employees based on their salary in descending order using RANK() OVER(ORDER BY Salary DESC).
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       RANK() OVER(ORDER BY Salary DESC) AS Salary_Rank
FROM Employees
ORDER BY Salary_Rank;
