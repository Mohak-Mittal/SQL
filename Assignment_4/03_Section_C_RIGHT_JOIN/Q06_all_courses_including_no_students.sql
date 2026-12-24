-- Q6. Display all courses, including courses that have no students enrolled, using RIGHT JOIN.
USE CompanyDB;
SELECT c.CourseID,
       c.CourseName,
       c.Fees,
       s.StudentID,
       s.StudentName
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID;
