-- SQL ASSIGNMENT 5: CASE OPERATORS AND CTE (10 QUESTIONS)
-- Runs setup + all 10 queries. MySQL 8.0.

/* ==================== SETUP ==================== */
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


/* ==================== Q01_salary_category.sql ==================== */
-- Q1. Display employee names and salaries. Use CASE to categorize employees: above 50000 = High Salary, between 30000 and 50000 = Medium Salary, below 30000 = Low Salary.
SELECT Emp_Name AS EmployeeName,
       Salary,
       CASE
           WHEN Salary > 50000 THEN 'High Salary'
           WHEN Salary BETWEEN 30000 AND 50000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS Salary_Category
FROM Employees;

/* ==================== Q02_age_classification.sql ==================== */
-- Q2. Display employee names and ages. Use CASE to classify: below 25 = Young, between 25 and 40 = Adult, above 40 = Senior.
SELECT Emp_Name AS EmployeeName,
       Age,
       CASE
           WHEN Age < 25 THEN 'Young'
           WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
           ELSE 'Senior'
       END AS Age_Group
FROM Employees;

-- Extra demo: nobody in the table is above 40, so 'Senior' never shows above.
-- This runs the same CASE on a few sample ages to prove all three branches work.
SELECT Age,
       CASE
           WHEN Age < 25 THEN 'Young'
           WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
           ELSE 'Senior'
       END AS Age_Group
FROM (SELECT 22 AS Age UNION ALL SELECT 33 UNION ALL SELECT 45) AS Sample_Ages;

/* ==================== Q03_bonus_category.sql ==================== */
-- Q3. Use CASE to assign a bonus category: above 60000 = 20% Bonus, between 40000 and 60000 = 10% Bonus, below 40000 = 5% Bonus.
SELECT Emp_Name AS EmployeeName,
       Salary,
       CASE
           WHEN Salary > 60000 THEN '20% Bonus'
           WHEN Salary BETWEEN 40000 AND 60000 THEN '10% Bonus'
           ELSE '5% Bonus'
       END AS Bonus_Category
FROM Employees;

/* ==================== Q04_department_labels.sql ==================== */
-- Q4. Display employee names and departments. Use CASE to assign department labels: IT = Technology, HR = Human Resources, Sales = Sales Team, all other departments = Other Department.
SELECT Emp_Name AS EmployeeName,
       Department,
       CASE Department
           WHEN 'IT' THEN 'Technology'
           WHEN 'HR' THEN 'Human Resources'
           WHEN 'Sales' THEN 'Sales Team'
           ELSE 'Other Department'
       END AS Department_Label
FROM Employees;

/* ==================== Q05_performance_category.sql ==================== */
-- Q5. Use CASE to display employee performance categories based on salary: above 70000 = Excellent, between 40000 and 70000 = Good, below 40000 = Average.
SELECT Emp_Name AS EmployeeName,
       Salary,
       CASE
           WHEN Salary > 70000 THEN 'Excellent'
           WHEN Salary BETWEEN 40000 AND 70000 THEN 'Good'
           ELSE 'Average'
       END AS Performance_Category
FROM Employees;

/* ==================== Q06_cte_high_salary.sql ==================== */
-- Q6. Create a CTE named HighSalary to display employees earning more than 50000.
WITH HighSalary AS (
    SELECT Emp_ID AS EmployeeID,
           Emp_Name AS EmployeeName,
           Department,
           Salary,
           Age,
           City,
           JoiningDate
    FROM Employees
    WHERE Salary > 50000
)
SELECT *
FROM HighSalary;

/* ==================== Q07_cte_it_employees.sql ==================== */
-- Q7. Create a CTE named ITEmployees to display employees working in the IT department.
WITH ITEmployees AS (
    SELECT Emp_ID AS EmployeeID,
           Emp_Name AS EmployeeName,
           Department,
           Salary,
           Age,
           City,
           JoiningDate
    FROM Employees
    WHERE Department = 'IT'
)
SELECT *
FROM ITEmployees;

/* ==================== Q08_cte_department_salary.sql ==================== */
-- Q8. Create a CTE named DepartmentSalary to calculate the total salary of each department.
WITH DepartmentSalary AS (
    SELECT Department,
           SUM(Salary) AS Total_Salary
    FROM Employees
    GROUP BY Department
)
SELECT *
FROM DepartmentSalary;

/* ==================== Q09_cte_young_employees.sql ==================== */
-- Q9. Create a CTE named YoungEmployees to display employees whose age is below 30. Display their names, ages, and departments.
WITH YoungEmployees AS (
    SELECT Emp_Name AS EmployeeName,
           Age,
           Department
    FROM Employees
    WHERE Age < 30
)
SELECT *
FROM YoungEmployees;

/* ==================== Q10_cte_top_5_employees.sql ==================== */
-- Q10. Create a CTE named TopEmployees to find the top 5 highest-paid employees using ORDER BY and LIMIT.
WITH TopEmployees AS (
    SELECT Emp_Name AS EmployeeName,
           Department,
           Salary
    FROM Employees
    ORDER BY Salary DESC
    LIMIT 5
)
SELECT *
FROM TopEmployees;
