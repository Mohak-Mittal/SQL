-- Q8. Create a CTE named DepartmentSalary to calculate the total salary of each department.
USE CompanyDB;
WITH DepartmentSalary AS (
    SELECT Department,
           SUM(Salary) AS Total_Salary
    FROM Employees
    GROUP BY Department
)
SELECT *
FROM DepartmentSalary;
