-- Q1. Display student names along with their course names using INNER JOIN.
USE CompanyDB;
SELECT s.StudentName,
       c.CourseName
FROM Students s
INNER JOIN Courses c
    ON s.CourseID = c.CourseID;
