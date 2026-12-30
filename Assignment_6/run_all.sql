-- SQL ASSIGNMENT 6: OVER(), RANK() AND CREATE VIEW (10 QUESTIONS)
-- Runs setup + all 10 queries. MySQL 8.0.

/* ==================== SETUP ==================== */
-- ==========================================================
-- SQL Assignment 6: OVER(), RANK() and CREATE VIEW
-- Database : CompanyDB  (same database as Assignments 1 to 5)
-- Table    : Employees  (same table, no new columns needed)
-- Written for MySQL 8.0 (window functions need 8.0 or newer).
-- Safe to run more than once.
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

-- 3) Verify: should show 35
SELECT COUNT(*) AS Total_Employees FROM Employees;

-- Column mapping used in this assignment:
--   EmployeeID = Emp_ID, EmployeeName = Emp_Name (same table as Assignments 1 to 5)
-- The queries and views rename them back with AS, so the output shows the
-- column names used in the assignment.


/* ==================== Q01_avg_salary_over.sql ==================== */
-- Q1. Display all employee names, departments, and salaries along with the average salary of all employees using AVG() OVER().
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       ROUND(AVG(Salary) OVER(), 2) AS Average_Salary
FROM Employees;

/* ==================== Q02_total_salary_over.sql ==================== */
-- Q2. Display employee names, departments, and salaries along with the total salary of all employees using SUM() OVER().
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       SUM(Salary) OVER() AS Total_Salary
FROM Employees;

/* ==================== Q03_avg_salary_by_department.sql ==================== */
-- Q3. Calculate the average salary department-wise using AVG() OVER(PARTITION BY Department).
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       ROUND(AVG(Salary) OVER(PARTITION BY Department), 2) AS Department_Avg_Salary
FROM Employees
ORDER BY Department;

/* ==================== Q04_rank_by_salary.sql ==================== */
-- Q4. Assign a rank to all employees based on their salary in descending order using RANK() OVER(ORDER BY Salary DESC).
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       RANK() OVER(ORDER BY Salary DESC) AS Salary_Rank
FROM Employees
ORDER BY Salary_Rank;

/* ==================== Q05_rank_within_department.sql ==================== */
-- Q5. Assign a separate salary rank to employees within each department using RANK() OVER(PARTITION BY Department ORDER BY Salary DESC).
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS Department_Rank
FROM Employees
ORDER BY Department, Department_Rank;

/* ==================== Q06_view_employee_details.sql ==================== */
-- Q6. Create a view named EmployeeDetails displaying EmployeeID, EmployeeName, Department, and City.
CREATE OR REPLACE VIEW EmployeeDetails AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       City
FROM Employees;

-- Retrieve data from the view
SELECT *
FROM EmployeeDetails;

/* ==================== Q07_view_high_salary_employees.sql ==================== */
-- Q7. Create a view named HighSalaryEmployees displaying employees whose salary is greater than 50000.
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       Salary,
       Age,
       City
FROM Employees
WHERE Salary > 50000;

-- Retrieve data from the view
SELECT *
FROM HighSalaryEmployees;

/* ==================== Q08_view_department_employees.sql ==================== */
-- Q8. Create a view named DepartmentEmployees displaying EmployeeName, Department, and Salary for all employees.
CREATE OR REPLACE VIEW DepartmentEmployees AS
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary
FROM Employees;

-- Retrieve data from the view
SELECT *
FROM DepartmentEmployees;

/* ==================== Q09_view_senior_employees.sql ==================== */
-- Q9. Create a view named SeniorEmployees displaying employees whose age is greater than 40.
-- Note: the oldest employee in the table is 36, so this view is created
-- correctly but returns 0 rows (the column headings still appear).
CREATE OR REPLACE VIEW SeniorEmployees AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       Salary,
       Age,
       City
FROM Employees
WHERE Age > 40;

-- Retrieve data from the view
SELECT *
FROM SeniorEmployees;

/* ==================== Q10_view_top_salary_employees.sql ==================== */
-- Q10. Create a view named TopSalaryEmployees displaying EmployeeID, EmployeeName, Department, and Salary for employees earning more than 70000.
CREATE OR REPLACE VIEW TopSalaryEmployees AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       Salary
FROM Employees
WHERE Salary > 70000;

-- Retrieve data from the view
SELECT *
FROM TopSalaryEmployees;
