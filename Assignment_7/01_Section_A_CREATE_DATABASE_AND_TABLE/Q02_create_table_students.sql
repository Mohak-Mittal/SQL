-- Q2. Create a table named Students with StudentID (Primary Key), StudentName, Age, Course, City and Fees.
USE InstituteDB;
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
