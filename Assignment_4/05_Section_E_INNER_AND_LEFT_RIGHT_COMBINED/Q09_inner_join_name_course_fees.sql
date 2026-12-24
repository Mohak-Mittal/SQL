-- Q9. Display student names, course names, and fees for all matching records using INNER JOIN.
USE CompanyDB;
SELECT s.StudentName,
       c.CourseName,
       c.Fees
FROM Students s
INNER JOIN Courses c
    ON s.CourseID = c.CourseID;
