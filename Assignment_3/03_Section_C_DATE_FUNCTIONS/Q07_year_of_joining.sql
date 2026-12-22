-- Q7. Extract the year from the JoiningDate of every employee using YEAR().
USE CompanyDB;
SELECT Emp_Name,
       JoiningDate,
       YEAR(JoiningDate) AS Joining_Year
FROM Employees;
