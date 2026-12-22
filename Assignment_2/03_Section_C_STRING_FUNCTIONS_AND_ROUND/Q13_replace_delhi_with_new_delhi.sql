-- Q13. Replace the word "Delhi" with "New Delhi" in the City column using REPLACE().
USE CompanyDB;
-- SELECT only: shows the replaced value without changing the stored data.
SELECT Emp_Name,
       City,
       REPLACE(City, 'Delhi', 'New Delhi') AS Updated_City
FROM Employees;
