-- Q3. Insert one student record into the Students table.
USE InstituteDB;
INSERT INTO Students (StudentID, StudentName, Age, Course, City, Fees)
VALUES (1, 'Amit Sharma', 21, 'Web Development', 'Delhi', 15000.00);

-- Verify the INSERT
SELECT * FROM Students;
