-- Q4. Display all students, including those who have not selected any course, using LEFT JOIN.
USE CompanyDB;
SELECT s.StudentID,
       s.StudentName,
       s.City,
       s.CourseID,
       c.CourseName,
       c.Fees
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID;
