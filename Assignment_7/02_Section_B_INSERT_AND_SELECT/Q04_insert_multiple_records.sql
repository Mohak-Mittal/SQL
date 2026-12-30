-- Q4. Insert at least 10 student records into the Students table using a single INSERT query.
USE InstituteDB;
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
