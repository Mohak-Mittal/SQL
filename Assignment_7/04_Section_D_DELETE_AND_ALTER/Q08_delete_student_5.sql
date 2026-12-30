-- Q8. Delete the student record whose StudentID is 5.
USE InstituteDB;
DELETE FROM Students
WHERE StudentID = 5;

-- Verify the DELETE: StudentID 5 is gone (11 records left)
SELECT *
FROM Students;
