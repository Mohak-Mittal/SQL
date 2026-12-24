-- Q7. Find students who have not enrolled in any course using LEFT JOIN and IS NULL.
USE CompanyDB;
-- Students with no matching row in Courses.
-- Simran has no course at all (NULL), and Neha and Karan picked CourseIDs
-- (104, 105) that do not exist in Courses, so all three have no match.
SELECT s.StudentID,
       s.StudentName,
       s.City,
       s.CourseID
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID
WHERE c.CourseID IS NULL;

-- Extra demo: only the student who has not selected any course at all
SELECT s.StudentID,
       s.StudentName,
       s.City
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID
WHERE s.CourseID IS NULL;
