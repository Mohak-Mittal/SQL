-- Q5. Assign a separate salary rank to employees within each department using RANK() OVER(PARTITION BY Department ORDER BY Salary DESC).
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS Department_Rank
FROM Employees
ORDER BY Department, Department_Rank;
