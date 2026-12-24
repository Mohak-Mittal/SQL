-- Q10. Display all students and all courses, including unmatched records, using LEFT JOIN and RIGHT JOIN. Write separate queries for both.
USE CompanyDB;
-- Query 1: LEFT JOIN, every student (with or without a matching course)
SELECT s.StudentID,
       s.StudentName,
       s.City,
       c.CourseID,
       c.CourseName,
       c.Fees
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID;

-- Query 2: RIGHT JOIN, every course (with or without a matching student)
SELECT s.StudentID,
       s.StudentName,
       s.City,
       c.CourseID,
       c.CourseName,
       c.Fees
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID;

-- Extra demo: both together (all students AND all courses in one result).
-- MySQL has no FULL JOIN, so UNION joins the LEFT and RIGHT results.
SELECT s.StudentID, s.StudentName, s.City, c.CourseID, c.CourseName, c.Fees
FROM Students s
LEFT JOIN Courses c ON s.CourseID = c.CourseID
UNION
SELECT s.StudentID, s.StudentName, s.City, c.CourseID, c.CourseName, c.Fees
FROM Students s
RIGHT JOIN Courses c ON s.CourseID = c.CourseID;
