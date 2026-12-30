-- Q7. Increase the fees of all students belonging to the Web Development course by 10%.
USE InstituteDB;
-- MySQL Workbench blocks UPDATE/DELETE whose WHERE does not use a key column
-- (Error 1175, Safe Update mode). Turning it off for this one statement:
SET SQL_SAFE_UPDATES = 0;

UPDATE Students
SET Fees = Fees * 1.10
WHERE Course = 'Web Development';

SET SQL_SAFE_UPDATES = 1;

-- Verify the UPDATE: 15000.00 becomes 16500.00
SELECT StudentID, StudentName, Course, Fees
FROM Students
WHERE Course = 'Web Development';
