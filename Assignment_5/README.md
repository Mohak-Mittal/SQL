<div align="center">

# 🧭 SQL Assignment 5: CASE Operators and CTE

### Labelling data with `CASE` and building readable queries with `WITH`

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Queries](https://img.shields.io/badge/Queries-10-success?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-35-blueviolet?style=for-the-badge)
![Marks](https://img.shields.io/badge/Total%20Marks-30-orange?style=for-the-badge)

</div>

---

## 📌 About

The fifth assignment in my SQL series. It reuses the same **`CompanyDB`** database and **`Employees`** table from Assignments [1](../Assignment_1), [2](../Assignment_2) and [3](../Assignment_3), and uses the **`JoiningDate`** column added in Assignment 3 (the setup adds it automatically if it's missing).

All 10 queries were tested on a real database. Every one runs without errors.

## 🧠 What's Covered

| Part | Concepts | Questions |
|---|---|:---:|
| 🏷️ **A. CASE Statement** (15 marks) | `CASE`, `WHEN`, `THEN`, `ELSE`, `END`, `BETWEEN` | Q1 – Q5 |
| 🧱 **B. CTE** (15 marks) | `WITH`, CTE + `SELECT`, `WHERE`, `SUM()` + `GROUP BY`, `ORDER BY` + `LIMIT` | Q6 – Q10 |

## 🗂️ Folder Structure

```text
Assignment_5/
├── 00_Setup/                    # Makes sure Employees has the JoiningDate column
├── 01_Part_A_CASE_STATEMENT/    # Q1 – Q5
├── 02_Part_B_CTE/               # Q6 – Q10
├── Photo/                       # Output screenshots
├── all_queries.txt              # All 10 queries in one file
├── run_all.sql                  # Setup + all 10 queries in one go
└── README.md
```

## 🧱 Table Used: `Employees`

| Column | Type | Assignment name |
|---|---|---|
| `Emp_ID` | `INT` (PK) | EmployeeID |
| `Emp_Name` | `VARCHAR(100)` | EmployeeName |
| `Department` | `VARCHAR(50)` | Department |
| `Salary` | `INT` | Salary |
| `Age` | `INT` | Age |
| `City` | `VARCHAR(50)` | City |
| `JoiningDate` | `DATE` | JoiningDate |

> The queries rename `Emp_ID` and `Emp_Name` back to `EmployeeID` and `EmployeeName` with `AS`, so the output shows the same column names as the assignment.

## 🚀 How to Run

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` and run it. It sets everything up and runs all 10 queries.
   **Or** run `00_Setup/00_setup.sql` first, then run each `Q__.sql` file with `Ctrl + Enter`.
3. Take a screenshot of each result and save it in the `Photo` folder.

> 💡 The setup is safe to run more than once. It never drops your table, and it works whether or not the earlier assignments were already run.

> ⚠️ **CTEs need MySQL 8.0 or newer.** Older versions don't support the `WITH` clause.

> ⚠️ **Non-root MySQL user?** Ask root to run:
> ```sql
> GRANT ALL PRIVILEGES ON CompanyDB.* TO 'your_user'@'localhost';
> FLUSH PRIVILEGES;
> ```

## ✨ Query Highlights

<details>
<summary><b>🏷️ Part A: CASE Statement</b></summary>

```sql
-- Q1. Salary category
SELECT Emp_Name AS EmployeeName,
       Salary,
       CASE
           WHEN Salary > 50000 THEN 'High Salary'
           WHEN Salary BETWEEN 30000 AND 50000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS Salary_Category
FROM Employees;

-- Q4. Department labels (simple CASE)
SELECT Emp_Name AS EmployeeName,
       Department,
       CASE Department
           WHEN 'IT' THEN 'Technology'
           WHEN 'HR' THEN 'Human Resources'
           WHEN 'Sales' THEN 'Sales Team'
           ELSE 'Other Department'
       END AS Department_Label
FROM Employees;
```
</details>

<details>
<summary><b>🧱 Part B: CTE</b></summary>

```sql
-- Q8. Total salary per department
WITH DepartmentSalary AS (
    SELECT Department,
           SUM(Salary) AS Total_Salary
    FROM Employees
    GROUP BY Department
)
SELECT *
FROM DepartmentSalary;

-- Q10. Top 5 highest-paid employees
WITH TopEmployees AS (
    SELECT Emp_Name AS EmployeeName, Department, Salary
    FROM Employees
    ORDER BY Salary DESC
    LIMIT 5
)
SELECT *
FROM TopEmployees;
```
</details>

## ✅ Expected Results (to check your screenshots)

| Query | Rows | What you should see |
|---|:-:|---|
| Q1 | 35 | High Salary **13**, Medium Salary **14**, Low Salary **8** |
| Q2 | 35 | Young **10**, Adult **25**, Senior **0** (see the note below) |
| Q3 | 35 | 20% Bonus **7**, 10% Bonus **12**, 5% Bonus **16** |
| Q4 | 35 | Technology **10**, Human Resources **6**, Sales Team **6**, Other Department **13** |
| Q5 | 35 | Excellent **2**, Good **17**, Average **16** |
| Q6 | 13 | Everyone earning more than 50000 |
| Q7 | 10 | All IT employees |
| Q8 | 6 | One row per department (see the table below) |
| Q9 | 25 | Employees under 30, with name, age and department |
| Q10 | 5 | Sanjay Kumar 85000, Aman Verma 72000, Ishita Roy 68000, Manav Bhatia 65000, Manish Sethi 63000 |

**Q8: total salary per department**

| Department | Total Salary |
|---|--:|
| Finance | 312,000 |
| HR | 222,000 |
| IT | 509,000 |
| Marketing | 166,500 |
| Sales | 217,000 |
| Support | 121,000 |

> 🧐 **Q2 has no "Senior" rows:** the oldest employee is 36, so nobody is above 40. The CASE is still correct. An extra demo query under Q2 runs the same CASE on sample ages 22, 33 and 45 to show that all three branches work.
>
> 🧐 **Boundary values:** `BETWEEN` includes both ends, so a salary of exactly 30000 (Ankit Jain) counts as *Medium Salary*, not Low.

## 📝 Quick Cheat Sheet

| Keyword | What it does | Example |
|---|---|---|
| `CASE` | Starts a if/else style expression | `CASE WHEN Salary > 50000 ...` |
| `WHEN ... THEN` | One condition and its result | `WHEN Age < 25 THEN 'Young'` |
| `ELSE` | Result when no condition matches | `ELSE 'Low Salary'` |
| `END` | Closes the CASE | `END AS Salary_Category` |
| Simple `CASE` | Compares one column to exact values | `CASE Department WHEN 'IT' THEN ...` |
| `WITH name AS (...)` | Defines a CTE (a named temporary result) | `WITH HighSalary AS (...)` |
| `SELECT ... FROM cte` | Uses the CTE like a table | `SELECT * FROM HighSalary` |

## 🎯 What I Learned

- `CASE` checks conditions from top to bottom and stops at the first match, so the order of `WHEN` lines matters
- `ELSE` catches everything that didn't match, which keeps NULL-like gaps out of the result
- A simple `CASE column WHEN value` is shorter than a searched `CASE WHEN condition` when comparing exact values
- A CTE gives a name to a sub-query, which makes long queries easier to read
- A CTE can hold `WHERE`, `GROUP BY` and `ORDER BY ... LIMIT`, and then be queried like a normal table

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
