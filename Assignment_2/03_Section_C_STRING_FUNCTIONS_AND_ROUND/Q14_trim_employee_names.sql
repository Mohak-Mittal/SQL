-- Q14. Remove extra spaces from employee names using TRIM().
USE CompanyDB;
SELECT Emp_Name,
       TRIM(Emp_Name) AS Trimmed_Name
FROM Employees;

-- Extra demo: TRIM on text that really has spaces around it
SELECT CONCAT('[', '   Aarav Sharma   ', ']')       AS Before_TRIM,
       CONCAT('[', TRIM('   Aarav Sharma   '), ']') AS After_TRIM;
