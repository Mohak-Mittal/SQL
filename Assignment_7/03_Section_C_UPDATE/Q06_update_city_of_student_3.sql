-- Q6. Update the city of a student whose StudentID is 3.
USE InstituteDB;
UPDATE Students
SET City = 'Mohali'
WHERE StudentID = 3;

-- Verify the UPDATE
SELECT *
FROM Students
WHERE StudentID = 3;
