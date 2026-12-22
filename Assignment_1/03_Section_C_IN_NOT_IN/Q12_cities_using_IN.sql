-- Q12. Display employees in Delhi, Mumbai, or Chandigarh.
SELECT *
FROM Employees
WHERE City IN ('Delhi', 'Mumbai', 'Chandigarh');
