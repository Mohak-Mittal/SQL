-- Q10. Calculate the number of days each employee has worked in the company using DATEDIFF() and the current date.
USE CompanyDB;
SELECT Emp_Name,
       JoiningDate,
       DATEDIFF(CURDATE(), JoiningDate) AS Days_Worked
FROM Employees;
