-- Q5. Display all courses along with the student names using RIGHT JOIN.
USE CompanyDB;
SELECT c.CourseName,
       s.StudentName
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID;
