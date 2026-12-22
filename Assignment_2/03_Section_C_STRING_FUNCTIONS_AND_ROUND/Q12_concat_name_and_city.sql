-- Q12. Display employee names and their city together in one column using CONCAT().
USE CompanyDB;
SELECT CONCAT(Emp_Name, ' - ', City) AS Name_And_City
FROM Employees;
