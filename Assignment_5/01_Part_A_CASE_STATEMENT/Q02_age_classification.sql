-- Q2. Display employee names and ages. Use CASE to classify: below 25 = Young, between 25 and 40 = Adult, above 40 = Senior.
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Age,
       CASE
           WHEN Age < 25 THEN 'Young'
           WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
           ELSE 'Senior'
       END AS Age_Group
FROM Employees;

-- Extra demo: nobody in the table is above 40, so 'Senior' never shows above.
-- This runs the same CASE on a few sample ages to prove all three branches work.
SELECT Age,
       CASE
           WHEN Age < 25 THEN 'Young'
           WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
           ELSE 'Senior'
       END AS Age_Group
FROM (SELECT 22 AS Age UNION ALL SELECT 33 UNION ALL SELECT 45) AS Sample_Ages;
