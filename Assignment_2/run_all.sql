-- SQL ASSIGNMENT 2: FUNCTIONS AND CLAUSES (20 QUESTIONS)
-- Runs setup + all 20 queries. MySQL 8.0.

/* ==================== SETUP ==================== */
-- ==========================================================
-- SQL Assignment 2: Functions and Clauses
-- Database : CompanyDB  (same database as Assignment 1)
-- Table    : Employees  (same table, plus a new Email column)
-- Written for MySQL 8.0. Safe to run more than once.
-- ==========================================================

CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

-- 1) Create the Employees table only if Assignment 1 has not already created it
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

-- 3) Add the new Email column (only if it does not exist yet)
SET @email_exists = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'Employees'
      AND COLUMN_NAME = 'Email'
);
SET @sql = IF(@email_exists = 0,
              'ALTER TABLE Employees ADD COLUMN Email VARCHAR(100)',
              'SELECT ''Email column already exists'' AS Info');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 4) Fill the Email column, e.g. 'Aarav Sharma' -> 'aarav.sharma@company.com'
UPDATE Employees
SET Email = LOWER(CONCAT(REPLACE(Emp_Name, ' ', '.'), '@company.com'))
WHERE Email IS NULL;

-- 5) Verify: should show 35
SELECT COUNT(*) AS Total_Employees FROM Employees;

-- Column mapping used in this assignment:
--   EmployeeID = Emp_ID, EmployeeName = Emp_Name (same table as Assignment 1)


/* ==================== Q01_order_by_salary_asc.sql ==================== */
-- Q1. Display all employee records in ascending order of Salary using ORDER BY.
SELECT *
FROM Employees
ORDER BY Salary ASC;

/* ==================== Q02_order_by_salary_desc.sql ==================== */
-- Q2. Display all employee records in descending order of Salary.
SELECT *
FROM Employees
ORDER BY Salary DESC;

/* ==================== Q03_total_salary_sum.sql ==================== */
-- Q3. Find the total salary of all employees using SUM().
SELECT SUM(Salary) AS Total_Salary
FROM Employees;

/* ==================== Q04_minimum_salary.sql ==================== */
-- Q4. Find the minimum salary from the Employees table using MIN().
SELECT MIN(Salary) AS Minimum_Salary
FROM Employees;

/* ==================== Q05_maximum_salary.sql ==================== */
-- Q5. Find the maximum salary from the Employees table using MAX().
SELECT MAX(Salary) AS Maximum_Salary
FROM Employees;

/* ==================== Q06_names_uppercase.sql ==================== */
-- Q6. Display all employee names in uppercase using UPPER().
SELECT UPPER(Emp_Name) AS Name_Uppercase
FROM Employees;

/* ==================== Q07_names_lowercase.sql ==================== */
-- Q7. Display all employee names in lowercase using LOWER().
SELECT LOWER(Emp_Name) AS Name_Lowercase
FROM Employees;

/* ==================== Q08_first_5_records_limit.sql ==================== */
-- Q8. Display only the first 5 employee records using LIMIT.
SELECT *
FROM Employees
LIMIT 5;

/* ==================== Q09_count_employees.sql ==================== */
-- Q9. Count the total number of employees using COUNT().
SELECT COUNT(*) AS Total_Employees
FROM Employees;

/* ==================== Q10_distinct_departments.sql ==================== */
-- Q10. Display all unique department names using DISTINCT.
SELECT DISTINCT Department
FROM Employees;

/* ==================== Q11_name_length.sql ==================== */
-- Q11. Find the length of each employee's name using LENGTH().
SELECT Emp_Name, LENGTH(Emp_Name) AS Name_Length
FROM Employees;

/* ==================== Q12_concat_name_and_city.sql ==================== */
-- Q12. Display employee names and their city together in one column using CONCAT().
SELECT CONCAT(Emp_Name, ' - ', City) AS Name_And_City
FROM Employees;

/* ==================== Q13_replace_delhi_with_new_delhi.sql ==================== */
-- Q13. Replace the word "Delhi" with "New Delhi" in the City column using REPLACE().
-- SELECT only: shows the replaced value without changing the stored data.
SELECT Emp_Name,
       City,
       REPLACE(City, 'Delhi', 'New Delhi') AS Updated_City
FROM Employees;

/* ==================== Q14_trim_employee_names.sql ==================== */
-- Q14. Remove extra spaces from employee names using TRIM().
SELECT Emp_Name,
       TRIM(Emp_Name) AS Trimmed_Name
FROM Employees;

-- Extra demo: TRIM on text that really has spaces around it
SELECT CONCAT('[', '   Aarav Sharma   ', ']')       AS Before_TRIM,
       CONCAT('[', TRIM('   Aarav Sharma   '), ']') AS After_TRIM;

/* ==================== Q15_round_salary.sql ==================== */
-- Q15. Display employee salaries rounded to the nearest whole number using ROUND().
SELECT Emp_Name,
       Salary,
       ROUND(Salary) AS Rounded_Salary
FROM Employees;

-- Extra demo: ROUND on a value that has decimals (salary after a 7.5% hike)
SELECT Emp_Name,
       Salary * 1.075         AS Salary_After_Hike,
       ROUND(Salary * 1.075)  AS Rounded_Salary_After_Hike
FROM Employees;

/* ==================== Q16_alias_name_and_monthly_salary.sql ==================== */
-- Q16. Display EmployeeName as Name and Salary as Monthly_Salary using AS.
SELECT Emp_Name AS Name,
       Salary   AS Monthly_Salary
FROM Employees;

/* ==================== Q17_top_3_highest_paid.sql ==================== */
-- Q17. Display the top 3 highest-paid employees using ORDER BY and LIMIT.
SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 3;

/* ==================== Q18_employees_per_department.sql ==================== */
-- Q18. Find the total number of employees in each department using COUNT() and GROUP BY.
SELECT Department,
       COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;

/* ==================== Q19_total_salary_per_department.sql ==================== */
-- Q19. Find the total salary paid in each department using SUM() and GROUP BY.
SELECT Department,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department;

/* ==================== Q20_min_max_salary_per_department.sql ==================== */
-- Q20. Display the minimum and maximum salary of employees in each department using MIN(), MAX(), and GROUP BY.
SELECT Department,
       MIN(Salary) AS Minimum_Salary,
       MAX(Salary) AS Maximum_Salary
FROM Employees
GROUP BY Department;
