-- ==========================================================
-- SQL Assignment 5: CASE Operators and CTE
-- Database : CompanyDB  (same database as Assignments 1 to 4)
-- Table    : Employees  (same table, uses the JoiningDate column)
-- Written for MySQL 8.0. Safe to run more than once.
-- ==========================================================

CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

-- 1) Create the Employees table only if it does not exist yet
CREATE TABLE IF NOT EXISTS Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Salary INT NOT NULL,
    Age INT NOT NULL,
    Gender VARCHAR(20) NOT NULL,
    Experience INT NOT NULL
);

-- 2) Insert the 35 employee records (INSERT IGNORE skips rows that already exist)
INSERT IGNORE INTO Employees
(Emp_ID, Emp_Name, Department, City, Salary, Age, Gender, Experience)
VALUES
(1, 'Aarav Sharma', 'IT', 'Delhi', 55000, 26, 'Male', 3),
(2, 'Ananya Gupta', 'HR', 'Mumbai', 32000, 24, 'Female', 2),
(3, 'Rohan Mehta', 'Finance', 'Chandigarh', 62000, 32, 'Male', 8),
(4, 'Priya Singh', 'Sales', 'Delhi', 28000, 23, 'Female', 1),
(5, 'Aman Verma', 'IT', 'Pune', 72000, 29, 'Male', 6),
(6, 'Neha Kapoor', 'Marketing', 'Mumbai', 45000, 27, 'Female', 4),
(7, 'Arjun Malhotra', 'IT', 'Chandigarh', 41000, 25, 'Male', 2),
(8, 'Simran Kaur', 'HR', 'Delhi', 24000, 22, 'Female', 1),
(9, 'Karan Patel', 'Finance', 'Ahmedabad', 58000, 30, 'Male', 5),
(10, 'Meera Nair', 'Sales', 'Mumbai', 35000, 28, 'Female', 3),
(11, 'Ankit Jain', 'IT', 'Delhi', 30000, 24, 'Male', 2),
(12, 'Ishita Roy', 'Finance', 'Kolkata', 68000, 34, 'Female', 9),
(13, 'Nitin Das', 'Support', 'Chandigarh', 22000, 21, 'Male', 1),
(14, 'Kavita Rao', 'HR', 'Pune', 39000, 31, 'Female', 7),
(15, 'Sanjay Kumar', 'IT', 'Mumbai', 85000, 36, 'Male', 11),
(16, 'Aisha Khan', 'Marketing', 'Delhi', 51000, 26, 'Female', 4),
(17, 'Varun Bansal', 'Sales', 'Chandigarh', 26000, 22, 'Male', 1),
(18, 'Pooja Arora', 'Finance', 'Delhi', 47000, 29, 'Female', 5),
(19, 'Manish Sethi', 'IT', 'Jaipur', 63000, 33, 'Male', 8),
(20, 'Diya Chawla', 'HR', 'Mumbai', 29000, 25, 'Female', 2),
(21, 'Rahul Anand', 'Sales', 'Pune', 61000, 30, 'Male', 6),
(22, 'Tanya Bose', 'Support', 'Delhi', 34000, 27, 'Female', 3),
(23, 'Aditya Sen', 'IT', 'Chandigarh', 48000, 28, 'Male', 4),
(24, 'Nisha Malhotra', 'Finance', 'Mumbai', 25000, 23, 'Female', 1),
(25, 'Devendra Joshi', 'Marketing', 'Jaipur', 39500, 31, 'Male', 7),
(26, 'Ritika Sinha', 'HR', 'Chandigarh', 56000, 29, 'Female', 5),
(27, 'Anil Thakur', 'IT', 'Delhi', 19000, 22, 'Male', 1),
(28, 'Sonia Khanna', 'Sales', 'Mumbai', 44000, 26, 'Female', 3),
(29, 'Manav Bhatia', 'Support', 'Pune', 65000, 35, 'Male', 10),
(30, 'Alisha Dutta', 'IT', 'Kolkata', 37000, 24, 'Female', 2),
(31, 'Kabir Sood', 'Finance', 'Chandigarh', 52000, 28, 'Male', 4),
(32, 'Nandini Rao', 'Marketing', 'Delhi', 31000, 25, 'Female', 2),
(33, 'Ayesha Mir', 'Sales', 'Ahmedabad', 23000, 21, 'Female', 1),
(34, 'Gaurav Menon', 'IT', 'Mumbai', 59000, 32, 'Male', 7),
(35, 'Maya Fernandes', 'HR', 'Delhi', 42000, 27, 'Female', 4);

-- 3) Add the JoiningDate column (only if it does not exist yet, e.g. from Assignment 3)
SET @jd_exists = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Employees' AND COLUMN_NAME = 'JoiningDate'
);
SET @sql = IF(@jd_exists = 0,
              'ALTER TABLE Employees ADD COLUMN JoiningDate DATE',
              'SELECT ''JoiningDate column already exists'' AS Info');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 4) Fill JoiningDate (same dates as Assignment 3; rows that already have one are kept)
UPDATE Employees e
JOIN (
    SELECT 1 AS id, '2023-06-08' AS jd
    UNION ALL SELECT 2, '2024-11-15'
    UNION ALL SELECT 3, '2018-04-22'
    UNION ALL SELECT 4, '2025-09-01'
    UNION ALL SELECT 5, '2020-02-08'
    UNION ALL SELECT 6, '2022-07-15'
    UNION ALL SELECT 7, '2024-12-22'
    UNION ALL SELECT 8, '2025-05-01'
    UNION ALL SELECT 9, '2021-10-08'
    UNION ALL SELECT 10, '2023-03-15'
    UNION ALL SELECT 11, '2024-08-22'
    UNION ALL SELECT 12, '2017-01-01'
    UNION ALL SELECT 13, '2025-06-08'
    UNION ALL SELECT 14, '2019-11-15'
    UNION ALL SELECT 15, '2015-04-22'
    UNION ALL SELECT 16, '2022-09-01'
    UNION ALL SELECT 17, '2025-02-08'
    UNION ALL SELECT 18, '2021-07-15'
    UNION ALL SELECT 19, '2018-12-22'
    UNION ALL SELECT 20, '2024-05-01'
    UNION ALL SELECT 21, '2020-10-08'
    UNION ALL SELECT 22, '2023-03-15'
    UNION ALL SELECT 23, '2022-08-22'
    UNION ALL SELECT 24, '2025-01-01'
    UNION ALL SELECT 25, '2019-06-08'
    UNION ALL SELECT 26, '2021-11-15'
    UNION ALL SELECT 27, '2025-04-22'
    UNION ALL SELECT 28, '2023-09-01'
    UNION ALL SELECT 29, '2016-02-08'
    UNION ALL SELECT 30, '2024-07-15'
    UNION ALL SELECT 31, '2022-12-22'
    UNION ALL SELECT 32, '2024-05-01'
    UNION ALL SELECT 33, '2025-10-08'
    UNION ALL SELECT 34, '2019-03-15'
    UNION ALL SELECT 35, '2022-08-22'
) d ON e.Emp_ID = d.id
SET e.JoiningDate = d.jd
WHERE e.JoiningDate IS NULL;

-- 5) Verify: should show 35 employees and 35 joining dates
SELECT COUNT(*) AS Total_Employees,
       COUNT(JoiningDate) AS With_JoiningDate
FROM Employees;

-- Column mapping used in this assignment:
--   EmployeeID = Emp_ID, EmployeeName = Emp_Name (same table as Assignments 1 to 4)
-- The queries below rename them back with AS, so the output shows the
-- column names used in the assignment.
