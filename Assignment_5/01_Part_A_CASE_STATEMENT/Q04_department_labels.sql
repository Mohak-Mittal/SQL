-- Q4. Display employee names and departments. Use CASE to assign department labels: IT = Technology, HR = Human Resources, Sales = Sales Team, all other departments = Other Department.
USE CompanyDB;
SELECT Emp_Name AS EmployeeName,
       Department,
       CASE Department
           WHEN 'IT' THEN 'Technology'
           WHEN 'HR' THEN 'Human Resources'
           WHEN 'Sales' THEN 'Sales Team'
           ELSE 'Other Department'
       END AS Department_Label
FROM Employees;
