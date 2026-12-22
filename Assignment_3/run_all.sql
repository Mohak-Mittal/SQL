-- SQL ASSIGNMENT 3: GROUP BY, DATE FUNCTIONS AND OTHER FUNCTIONS (15 QUESTIONS)
-- Runs setup + all 15 queries. MySQL 8.0.

/* ==================== SETUP ==================== */
-- ==========================================================
-- SQL Assignment 3: GROUP BY, Date Functions and Other Functions
-- Database : CompanyDB  (same database as Assignments 1 and 2)
-- Table    : Employees  (same table, plus JoiningDate, DateOfBirth, Bonus)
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

-- 3) Add the new columns (each one only if it does not exist yet)
SET @joiningdate_exists = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Employees' AND COLUMN_NAME = 'JoiningDate'
);
SET @sql = IF(@joiningdate_exists = 0,
              'ALTER TABLE Employees ADD COLUMN JoiningDate DATE',
              'SELECT ''JoiningDate column already exists'' AS Info');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @dateofbirth_exists = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Employees' AND COLUMN_NAME = 'DateOfBirth'
);
SET @sql = IF(@dateofbirth_exists = 0,
              'ALTER TABLE Employees ADD COLUMN DateOfBirth DATE',
              'SELECT ''DateOfBirth column already exists'' AS Info');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @bonus_exists = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'Employees' AND COLUMN_NAME = 'Bonus'
);
SET @sql = IF(@bonus_exists = 0,
              'ALTER TABLE Employees ADD COLUMN Bonus DECIMAL(10,2)',
              'SELECT ''Bonus column already exists'' AS Info');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 4) Fill the new columns (Bonus stays NULL for some employees on purpose,
--    so that Q13 and Q14 have something to show)
UPDATE Employees e
JOIN (
    SELECT 1 AS id, '2023-06-08' AS jd, '2000-08-12' AS dob, 3575.25 AS b
    UNION ALL SELECT 2, '2024-11-15', '2002-04-23', 2240.50
    UNION ALL SELECT 3, '2018-04-22', '1994-11-06', NULL
    UNION ALL SELECT 4, '2025-09-01', '2003-07-17', 2521.00
    UNION ALL SELECT 5, '2020-02-08', '1997-03-28', 7561.25
    UNION ALL SELECT 6, '2022-07-15', '1999-10-11', NULL
    UNION ALL SELECT 7, '2024-12-22', '2001-06-22', 5126.75
    UNION ALL SELECT 8, '2025-05-01', '2004-02-05', 1202.00
    UNION ALL SELECT 9, '2021-10-08', '1996-09-16', NULL
    UNION ALL SELECT 10, '2023-03-15', '1998-05-27', 2452.50
    UNION ALL SELECT 11, '2024-08-22', '2002-01-10', 2552.75
    UNION ALL SELECT 12, '2017-01-01', '1992-08-21', NULL
    UNION ALL SELECT 13, '2025-06-08', '2005-04-04', 2313.25
    UNION ALL SELECT 14, '2019-11-15', '1995-11-15', 4293.50
    UNION ALL SELECT 15, '2015-04-22', '1990-07-26', NULL
    UNION ALL SELECT 16, '2022-09-01', '2000-03-09', 2554.00
    UNION ALL SELECT 17, '2025-02-08', '2004-10-20', 1694.25
    UNION ALL SELECT 18, '2021-07-15', '1997-06-03', NULL
    UNION ALL SELECT 19, '2018-12-22', '1993-02-14', 5359.75
    UNION ALL SELECT 20, '2024-05-01', '2001-09-25', 2615.00
    UNION ALL SELECT 21, '2020-10-08', '1996-05-08', NULL
    UNION ALL SELECT 22, '2023-03-15', '1999-01-19', 3745.50
    UNION ALL SELECT 23, '2022-08-22', '1998-08-02', 6005.75
    UNION ALL SELECT 24, '2025-01-01', '2003-04-13', NULL
    UNION ALL SELECT 25, '2019-06-08', '1995-11-24', 2573.75
    UNION ALL SELECT 26, '2021-11-15', '1997-07-07', 3926.50
    UNION ALL SELECT 27, '2025-04-22', '2004-03-18', NULL
    UNION ALL SELECT 28, '2023-09-01', '2000-10-01', 3967.00
    UNION ALL SELECT 29, '2016-02-08', '1991-06-12', 6832.25
    UNION ALL SELECT 30, '2024-07-15', '2002-02-23', NULL
    UNION ALL SELECT 31, '2022-12-22', '1998-09-06', 6507.75
    UNION ALL SELECT 32, '2024-05-01', '2001-05-17', 1558.00
    UNION ALL SELECT 33, '2025-10-08', '2005-01-28', NULL
    UNION ALL SELECT 34, '2019-03-15', '1994-08-11', 4138.50
    UNION ALL SELECT 35, '2022-08-22', '1999-04-22', 3578.75
) d ON e.Emp_ID = d.id
SET e.JoiningDate = d.jd,
    e.DateOfBirth = d.dob,
    e.Bonus       = d.b
WHERE e.JoiningDate IS NULL;

-- 5) Verify: 35 employees, some with a NULL bonus
SELECT COUNT(*) AS Total_Employees,
       SUM(Bonus IS NULL) AS Bonus_Is_NULL,
       SUM(Bonus IS NOT NULL) AS Bonus_Is_Not_NULL
FROM Employees;

-- Column mapping used in this assignment:
--   EmployeeID = Emp_ID, EmployeeName = Emp_Name (same table as Assignments 1 and 2)


/* ==================== Q01_total_salary_per_department.sql ==================== */
-- Q1. Display the total salary of employees department-wise using GROUP BY.
SELECT Department,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department;

/* ==================== Q02_employees_per_department.sql ==================== */
-- Q2. Count the number of employees in each department using GROUP BY and COUNT().
SELECT Department,
       COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;

/* ==================== Q03_average_salary_per_department.sql ==================== */
-- Q3. Find the average salary of employees in each department using GROUP BY and AVG().
SELECT Department,
       AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department;

/* ==================== Q04_max_min_salary_per_department.sql ==================== */
-- Q4. Display department-wise maximum and minimum salaries using MAX() and MIN().
SELECT Department,
       MAX(Salary) AS Maximum_Salary,
       MIN(Salary) AS Minimum_Salary
FROM Employees
GROUP BY Department;

/* ==================== Q05_order_by_joining_date_asc.sql ==================== */
-- Q5. Display all employee records in ascending order of their JoiningDate.
SELECT *
FROM Employees
ORDER BY JoiningDate ASC;

/* ==================== Q06_order_by_salary_desc.sql ==================== */
-- Q6. Display employee records in descending order of Salary.
SELECT *
FROM Employees
ORDER BY Salary DESC;

/* ==================== Q07_year_of_joining.sql ==================== */
-- Q7. Extract the year from the JoiningDate of every employee using YEAR().
SELECT Emp_Name,
       JoiningDate,
       YEAR(JoiningDate) AS Joining_Year
FROM Employees;

/* ==================== Q08_month_of_joining.sql ==================== */
-- Q8. Extract the month from the JoiningDate using MONTH().
SELECT Emp_Name,
       JoiningDate,
       MONTH(JoiningDate) AS Joining_Month
FROM Employees;

/* ==================== Q09_current_date.sql ==================== */
-- Q9. Display the current date using CURDATE().
SELECT CURDATE() AS Today_Date;

/* ==================== Q10_days_worked_datediff.sql ==================== */
-- Q10. Calculate the number of days each employee has worked in the company using DATEDIFF() and the current date.
SELECT Emp_Name,
       JoiningDate,
       DATEDIFF(CURDATE(), JoiningDate) AS Days_Worked
FROM Employees;

/* ==================== Q11_salary_floor.sql ==================== */
-- Q11. Display employee salaries rounded down to the nearest whole number using FLOOR().
SELECT Emp_Name,
       Salary,
       FLOOR(Salary) AS Floor_Salary
FROM Employees;

-- Extra demo: FLOOR on a column that has decimals (Bonus)
SELECT Emp_Name,
       Bonus,
       FLOOR(Bonus) AS Floor_Bonus
FROM Employees
WHERE Bonus IS NOT NULL;

/* ==================== Q12_salary_ceil.sql ==================== */
-- Q12. Display employee salaries rounded up to the nearest whole number using CEIL().
SELECT Emp_Name,
       Salary,
       CEIL(Salary) AS Ceil_Salary
FROM Employees;

-- Extra demo: CEIL on a column that has decimals (Bonus)
SELECT Emp_Name,
       Bonus,
       CEIL(Bonus) AS Ceil_Bonus
FROM Employees
WHERE Bonus IS NOT NULL;

/* ==================== Q13_bonus_is_null.sql ==================== */
-- Q13. Display all employees whose Bonus value is NULL using IS NULL.
SELECT *
FROM Employees
WHERE Bonus IS NULL;

/* ==================== Q14_bonus_is_not_null.sql ==================== */
-- Q14. Display all employees whose Bonus value is not NULL using IS NOT NULL.
SELECT *
FROM Employees
WHERE Bonus IS NOT NULL;

/* ==================== Q15_total_salary_desc_per_department.sql ==================== */
-- Q15. Display department-wise total salary in descending order of total salary using GROUP BY and ORDER BY.
SELECT Department,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department
ORDER BY Total_Salary DESC;
