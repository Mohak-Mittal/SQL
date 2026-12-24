-- Q3. Display all students along with their course names using LEFT JOIN.
USE CompanyDB;
SELECT s.StudentName,
       c.CourseName
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID;
