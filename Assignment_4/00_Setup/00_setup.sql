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
