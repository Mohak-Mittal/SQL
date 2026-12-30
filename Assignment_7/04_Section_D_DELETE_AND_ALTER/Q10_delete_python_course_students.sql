-- Q10. Delete all student records belonging to the course named Python.
USE InstituteDB;
-- Course is not a key column, so Safe Update mode must be off for this statement
-- (same reason as Q7).
SET SQL_SAFE_UPDATES = 0;

DELETE FROM Students
WHERE Course = 'Python';

SET SQL_SAFE_UPDATES = 1;

-- Verify the DELETE: no Python students left (8 records left)
SELECT *
FROM Students;
