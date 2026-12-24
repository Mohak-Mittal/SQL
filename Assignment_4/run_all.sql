-- SQL ASSIGNMENT 4: JOINS (10 QUESTIONS)
-- Runs setup + all 10 queries. MySQL 8.0.

/* ==================== SETUP ==================== */
-- ==========================================================
-- SQL Assignment 4: Joins (INNER JOIN, LEFT JOIN and RIGHT JOIN)
-- Database : CompanyDB  (same database as Assignments 1 to 3)
-- Tables   : Courses, Students  (two new tables)
-- Written for MySQL 8.0. Safe to run more than once.
-- Only Students and Courses are dropped and re-created.
-- The Employees table from the other assignments is never touched.
-- ==========================================================

CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

-- Drop Students first (it points at Courses), then Courses
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Courses;

-- Table 2 of the assignment: Courses
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Fees INT NOT NULL
);

INSERT INTO Courses (CourseID, CourseName, Fees) VALUES
(101, 'Web Development', 15000),
(102, 'Data Analytics', 12000),
(103, 'Python', 10000),
(106, 'Java', 18000),
(107, 'Cloud Computing', 20000);

-- Table 1 of the assignment: Students
-- CourseID is allowed to be NULL (Simran has not picked a course).
-- No FOREIGN KEY on purpose: students 4 and 5 use CourseIDs (104, 105)
-- that do not exist in Courses, so the data has unmatched rows to demonstrate.
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    CourseID INT NULL
);

INSERT INTO Students (StudentID, StudentName, City, CourseID) VALUES
(1, 'Amit', 'Delhi', 101),
(2, 'Rahul', 'Mohali', 102),
(3, 'Priya', 'Chandigarh', 103),
(4, 'Neha', 'Delhi', 104),
(5, 'Karan', 'Ludhiana', 105),
(6, 'Simran', 'Amritsar', NULL);

-- Verify: Students = 6, Courses = 5
SELECT (SELECT COUNT(*) FROM Students) AS Total_Students,
       (SELECT COUNT(*) FROM Courses)  AS Total_Courses;


/* ==================== Q01_student_and_course_name.sql ==================== */
-- Q1. Display student names along with their course names using INNER JOIN.
SELECT s.StudentName,
       c.CourseName
FROM Students s
INNER JOIN Courses c
    ON s.CourseID = c.CourseID;

/* ==================== Q02_id_name_course_fees.sql ==================== */
-- Q2. Display StudentID, StudentName, CourseName, and Fees using INNER JOIN.
SELECT s.StudentID,
       s.StudentName,
       c.CourseName,
       c.Fees
FROM Students s
INNER JOIN Courses c
    ON s.CourseID = c.CourseID;

/* ==================== Q03_all_students_with_course_name.sql ==================== */
-- Q3. Display all students along with their course names using LEFT JOIN.
SELECT s.StudentName,
       c.CourseName
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID;

/* ==================== Q04_all_students_including_no_course.sql ==================== */
-- Q4. Display all students, including those who have not selected any course, using LEFT JOIN.
SELECT s.StudentID,
       s.StudentName,
       s.City,
       s.CourseID,
       c.CourseName,
       c.Fees
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID;

/* ==================== Q05_all_courses_with_student_name.sql ==================== */
-- Q5. Display all courses along with the student names using RIGHT JOIN.
SELECT c.CourseName,
       s.StudentName
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID;

/* ==================== Q06_all_courses_including_no_students.sql ==================== */
-- Q6. Display all courses, including courses that have no students enrolled, using RIGHT JOIN.
SELECT c.CourseID,
       c.CourseName,
       c.Fees,
       s.StudentID,
       s.StudentName
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID;

/* ==================== Q07_students_without_course_left_join_is_null.sql ==================== */
-- Q7. Find students who have not enrolled in any course using LEFT JOIN and IS NULL.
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

/* ==================== Q08_courses_without_students_right_join_is_null.sql ==================== */
-- Q8. Find courses that have no students enrolled using RIGHT JOIN and IS NULL.
SELECT c.CourseID,
       c.CourseName,
       c.Fees
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID
WHERE s.StudentID IS NULL;

/* ==================== Q09_inner_join_name_course_fees.sql ==================== */
-- Q9. Display student names, course names, and fees for all matching records using INNER JOIN.
SELECT s.StudentName,
       c.CourseName,
       c.Fees
FROM Students s
INNER JOIN Courses c
    ON s.CourseID = c.CourseID;

/* ==================== Q10_left_join_and_right_join_separate_queries.sql ==================== */
-- Q10. Display all students and all courses, including unmatched records, using LEFT JOIN and RIGHT JOIN. Write separate queries for both.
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
