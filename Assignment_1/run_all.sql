-- SQL ASSIGNMENT: BASIC SQL QUERIES (20 QUESTIONS)
-- MySQL-compatible script. Run the setup section first.

/* ==================== SETUP ==================== */
-- SQL Assignment: CompanyDB
-- Database setup and sample data
-- Run this file first. Written for MySQL.

CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Salary INT NOT NULL,
    Age INT NOT NULL,
    Gender VARCHAR(20) NOT NULL,
    Experience INT NOT NULL
);

INSERT INTO Employees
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

-- Verify that all 35 employee records were inserted.
SELECT COUNT(*) AS Total_Employees FROM Employees;


/* ==================== Q01_display_all_records.sql ==================== */
-- Q1. Display all records from the Employees table.
SELECT *
FROM Employees;

/* ==================== Q02_display_selected_columns.sql ==================== */
-- Q2. Display Emp_Name, Department, and Salary.
SELECT Emp_Name, Department, Salary
FROM Employees;

/* ==================== Q03_salary_greater_than_30000.sql ==================== */
-- Q3. Display employees whose salary is greater than 30000.
SELECT *
FROM Employees
WHERE Salary > 30000;

/* ==================== Q04_IT_department.sql ==================== */
-- Q4. Display employees who belong to the IT department.
SELECT *
FROM Employees
WHERE Department = 'IT';

/* ==================== Q05_age_less_than_25.sql ==================== */
-- Q5. Display employees whose age is less than 25.
SELECT *
FROM Employees
WHERE Age < 25;

/* ==================== Q06_IT_and_salary_over_40000.sql ==================== */
-- Q6. Display employees in IT with salary greater than 40000.
SELECT *
FROM Employees
WHERE Department = 'IT' AND Salary > 40000;

/* ==================== Q07_HR_or_Finance.sql ==================== */
-- Q7. Display employees in HR or Finance using OR.
SELECT *
FROM Employees
WHERE Department = 'HR' OR Department = 'Finance';

/* ==================== Q08_Delhi_and_age_over_25.sql ==================== */
-- Q8. Display employees in Delhi whose age is greater than 25.
SELECT *
FROM Employees
WHERE City = 'Delhi' AND Age > 25;

/* ==================== Q09_not_IT_department.sql ==================== */
-- Q9. Display employees who do not belong to IT.
SELECT *
FROM Employees
WHERE NOT Department = 'IT';

/* ==================== Q10_salary_outside_range.sql ==================== */
-- Q10. Display employees whose salary is below 25000 or above 60000.
SELECT *
FROM Employees
WHERE Salary < 25000 OR Salary > 60000;

/* ==================== Q11_departments_using_IN.sql ==================== */
-- Q11. Display employees in IT, HR, or Sales using IN.
SELECT *
FROM Employees
WHERE Department IN ('IT', 'HR', 'Sales');

/* ==================== Q12_cities_using_IN.sql ==================== */
-- Q12. Display employees in Delhi, Mumbai, or Chandigarh.
SELECT *
FROM Employees
WHERE City IN ('Delhi', 'Mumbai', 'Chandigarh');

/* ==================== Q13_exclude_HR_and_Finance.sql ==================== */
-- Q13. Display employees who are not in HR or Finance using NOT IN.
SELECT *
FROM Employees
WHERE Department NOT IN ('HR', 'Finance');

/* ==================== Q14_names_start_with_A.sql ==================== */
-- Q14. Display employees whose names start with A.
SELECT *
FROM Employees
WHERE Emp_Name LIKE 'A%';

/* ==================== Q15_names_end_with_a.sql ==================== */
-- Q15. Display employees whose names end with a.
SELECT *
FROM Employees
WHERE Emp_Name LIKE '%a';

/* ==================== Q16_names_contain_n.sql ==================== */
-- Q16. Display employees whose names contain the letter n.
SELECT *
FROM Employees
WHERE Emp_Name LIKE '%n%';

/* ==================== Q17_salary_between_30000_60000.sql ==================== */
-- Q17. Display employees whose salary is between 30000 and 60000 (inclusive).
SELECT *
FROM Employees
WHERE Salary BETWEEN 30000 AND 60000;

/* ==================== Q18_age_between_22_30.sql ==================== */
-- Q18. Display employees whose age is between 22 and 30 (inclusive).
SELECT *
FROM Employees
WHERE Age BETWEEN 22 AND 30;

/* ==================== Q19_salary_alias.sql ==================== */
-- Q19. Display employee name and salary with Salary aliased as Monthly_Salary.
SELECT Emp_Name, Salary AS Monthly_Salary
FROM Employees;

/* ==================== Q20_column_aliases_and_salary_filter.sql ==================== */
-- Q20. Display name, department, and salary for salaries between 25000 and 50000.
-- Rename Emp_Name as Employee_Name and Salary as Employee_Salary.
SELECT Emp_Name AS Employee_Name,
       Department,
       Salary AS Employee_Salary
FROM Employees
WHERE Salary BETWEEN 25000 AND 50000;