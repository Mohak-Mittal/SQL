-- Q8. Extract the month from the JoiningDate using MONTH().
USE CompanyDB;
SELECT Emp_Name,
       JoiningDate,
       MONTH(JoiningDate) AS Joining_Month
FROM Employees;
