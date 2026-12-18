-- Q13. Display employees who are not in HR or Finance using NOT IN.
SELECT *
FROM Employees
WHERE Department NOT IN ('HR', 'Finance');
