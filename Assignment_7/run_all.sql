-- SQL ASSIGNMENT 7: CREATE, INSERT, UPDATE AND DELETE (Q9 skipped)
-- Starts from a clean InstituteDB, then runs Q1 to Q10 in order. MySQL 8.0.

/* ==================== RESET ==================== */
-- ==========================================================
-- Optional reset: wipes InstituteDB so you can start the assignment again.
-- Only InstituteDB is dropped. CompanyDB and its tables are never touched.
-- run_all.sql runs this first, so every run starts from the same clean state.
-- ==========================================================
DROP DATABASE IF EXISTS InstituteDB;


/* ==================== Q01_create_database.sql ==================== */
-- Q1. Create a database named InstituteDB and select it using the appropriate SQL command.
CREATE DATABASE IF NOT EXISTS InstituteDB;
USE InstituteDB;

-- Verify: the selected database
SELECT DATABASE() AS Current_Database;

/* ==================== Q02_create_table_students.sql ==================== */
-- Q2. Create a table named Students with StudentID (Primary Key), StudentName, Age, Course, City and Fees.
CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Age INT,
    Course VARCHAR(50),
    City VARCHAR(50),
    Fees DECIMAL(10,2)
);

-- Verify: the table structure
DESCRIBE Students;

/* ==================== Q03_insert_single_record.sql ==================== */
-- Q3. Insert one student record into the Students table.
INSERT INTO Students (StudentID, StudentName, Age, Course, City, Fees)
VALUES (1, 'Amit Sharma', 21, 'Web Development', 'Delhi', 15000.00);

-- Verify the INSERT
SELECT * FROM Students;

/* ==================== Q04_insert_multiple_records.sql ==================== */
-- Q4. Insert at least 10 student records into the Students table using a single INSERT query.
INSERT INTO Students (StudentID, StudentName, Age, Course, City, Fees)
VALUES
(2, 'Rahul Verma', 22, 'Data Analytics', 'Mohali', 12000.00),
(3, 'Priya Singh', 20, 'Python', 'Chandigarh', 10000.00),
(4, 'Neha Gupta', 23, 'Web Development', 'Delhi', 15000.00),
(5, 'Karan Mehta', 24, 'Java', 'Ludhiana', 18000.00),
(6, 'Simran Kaur', 21, 'Python', 'Amritsar', 10000.00),
(7, 'Rohit Malhotra', 22, 'Cloud Computing', 'Patiala', 20000.00),
(8, 'Anjali Bansal', 20, 'Web Development', 'Mohali', 15000.00),
(9, 'Varun Arora', 25, 'Data Analytics', 'Chandigarh', 12000.00),
(10, 'Pooja Sethi', 22, 'Python', 'Jalandhar', 10000.00),
(11, 'Manish Thakur', 23, 'Java', 'Panchkula', 18000.00),
(12, 'Divya Khanna', 21, 'Web Development', 'Ludhiana', 15000.00);

-- Verify the INSERT: 1 record from Q3 + 11 records from this query = 12
SELECT COUNT(*) AS Total_Students FROM Students;

/* ==================== Q05_display_all_records.sql ==================== */
-- Q5. Display all student records using SELECT.
SELECT *
FROM Students;

/* ==================== Q06_update_city_of_student_3.sql ==================== */
-- Q6. Update the city of a student whose StudentID is 3.
UPDATE Students
SET City = 'Mohali'
WHERE StudentID = 3;

-- Verify the UPDATE
SELECT *
FROM Students
WHERE StudentID = 3;

/* ==================== Q07_increase_web_development_fees_10_percent.sql ==================== */
-- Q7. Increase the fees of all students belonging to the Web Development course by 10%.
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

/* ==================== Q08_delete_student_5.sql ==================== */
-- Q8. Delete the student record whose StudentID is 5.
DELETE FROM Students
WHERE StudentID = 5;

-- Verify the DELETE: StudentID 5 is gone (11 records left)
SELECT *
FROM Students;

/* ==================== Q09_SKIPPED_alter_table.sql ==================== */
-- Q9. SKIPPED (ALTER TABLE has not been taught yet)

/* ==================== Q10_delete_python_course_students.sql ==================== */
-- Q10. Delete all student records belonging to the course named Python.
-- Course is not a key column, so Safe Update mode must be off for this statement
-- (same reason as Q7).
SET SQL_SAFE_UPDATES = 0;

DELETE FROM Students
WHERE Course = 'Python';

SET SQL_SAFE_UPDATES = 1;

-- Verify the DELETE: no Python students left (8 records left)
SELECT *
FROM Students;
