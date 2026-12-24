-- Q8. Find courses that have no students enrolled using RIGHT JOIN and IS NULL.
USE CompanyDB;
SELECT c.CourseID,
       c.CourseName,
       c.Fees
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID
WHERE s.StudentID IS NULL;
