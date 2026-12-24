-- Q2. Display StudentID, StudentName, CourseName, and Fees using INNER JOIN.
USE CompanyDB;
SELECT s.StudentID,
       s.StudentName,
       c.CourseName,
       c.Fees
FROM Students s
INNER JOIN Courses c
    ON s.CourseID = c.CourseID;
