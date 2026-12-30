<div align="center">

# 🪟 SQL Assignment 6: OVER(), RANK() and CREATE VIEW

### Window functions and reusable views on `CompanyDB`

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Queries](https://img.shields.io/badge/Queries-10-success?style=for-the-badge)
![Views](https://img.shields.io/badge/Views-5-blueviolet?style=for-the-badge)
![Marks](https://img.shields.io/badge/Total%20Marks-30-orange?style=for-the-badge)

</div>

---

## 📌 About

The sixth assignment in my SQL series. It reuses the same **`CompanyDB`** database and **`Employees`** table from the earlier assignments. No new columns were needed this time.

- **Part A** uses window functions (`OVER`, `PARTITION BY`, `RANK`) to add totals, averages and ranks next to every employee row.
- **Part B** creates 5 views, and each one is queried with `SELECT`.

All 10 queries were tested on a real database. Every one runs without errors.

## 🧠 What's Covered

| Part | Concepts | Questions |
|---|---|:---:|
| 🪟 **A. OVER() and RANK()** (15 marks) | `AVG() OVER()`, `SUM() OVER()`, `PARTITION BY`, `RANK() OVER(ORDER BY ...)` | Q1 – Q5 |
| 👁️ **B. CREATE VIEW** (15 marks) | `CREATE VIEW`, `SELECT` from a view, filtering inside a view | Q6 – Q10 |

## 🗂️ Folder Structure

```text
Assignment_6/
├── 00_Setup/                    # Makes sure the Employees table and 35 records exist
├── 01_Part_A_OVER_AND_RANK/     # Q1 – Q5
├── 02_Part_B_CREATE_VIEW/       # Q6 – Q10 (each creates a view, then selects from it)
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
| `City` | `VARCHAR(50)` | City |
| `Salary` | `INT` | Salary |
| `Age` | `INT` | Age |

> The queries and views rename `Emp_ID` and `Emp_Name` back to `EmployeeID` and `EmployeeName` with `AS`, so the output shows the same column names as the assignment.

## 🚀 How to Run

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` and run it. It sets everything up, runs the 5 window queries, creates the 5 views and selects from each.
   **Or** run `00_Setup/00_setup.sql` first, then run each `Q__.sql` file with `Ctrl + Enter`.
3. Take a screenshot of each result and save it in the `Photo` folder.
4. To see the views in Workbench, click the refresh icon in the Schemas panel and expand `companydb` → **Views**.

> 💡 The setup is safe to run more than once. Views use `CREATE OR REPLACE VIEW`, so running them again never gives an "already exists" error.

> ⚠️ **Window functions need MySQL 8.0 or newer.**

> ⚠️ **Non-root MySQL user?** Ask root to run:
> ```sql
> GRANT ALL PRIVILEGES ON CompanyDB.* TO 'your_user'@'localhost';
> FLUSH PRIVILEGES;
> ```
> (`ALL PRIVILEGES` already includes `CREATE VIEW`.)

## ✨ Query Highlights

<details>
<summary><b>🪟 Part A: OVER() and RANK()</b></summary>

```sql
-- Q1. Every employee next to the overall average salary
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       ROUND(AVG(Salary) OVER(), 2) AS Average_Salary
FROM Employees;

-- Q3. Average salary of each employee's own department
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       ROUND(AVG(Salary) OVER(PARTITION BY Department), 2) AS Department_Avg_Salary
FROM Employees;

-- Q5. Rank inside each department
SELECT Emp_Name AS EmployeeName,
       Department,
       Salary,
       RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS Department_Rank
FROM Employees;
```
</details>

<details>
<summary><b>👁️ Part B: CREATE VIEW</b></summary>

```sql
-- Q7. High salary view
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Emp_ID AS EmployeeID,
       Emp_Name AS EmployeeName,
       Department,
       Salary,
       Age,
       City
FROM Employees
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees;
```
</details>

## ✅ Expected Results (to check your screenshots)

**Part A**

| Query | Rows | What you should see |
|---|:-:|---|
| Q1 | 35 | `Average_Salary` = **44214.29** on every row |
| Q2 | 35 | `Total_Salary` = **1547500** on every row |
| Q3 | 35 | Department averages as in the table below |
| Q4 | 35 | Sanjay Kumar rank **1** (85000), Aman Verma **2**, Ishita Roy **3** ... Anil Thakur rank **35** (19000) |
| Q5 | 35 | Rank 1 in each department as in the table below |

| Department | Average Salary (Q3) | Rank 1 in the department (Q5) |
|---|--:|---|
| Finance | 52,000.00 | Ishita Roy (68,000) |
| HR | 37,000.00 | Ritika Sinha (56,000) |
| IT | 50,900.00 | Sanjay Kumar (85,000) |
| Marketing | 41,625.00 | Aisha Khan (51,000) |
| Sales | 36,166.67 | Rahul Anand (61,000) |
| Support | 40,333.33 | Manav Bhatia (65,000) |

**Part B (views)**

| Query | View | Rows |
|---|---|:-:|
| Q6 | `EmployeeDetails` | 35 |
| Q7 | `HighSalaryEmployees` | 13 |
| Q8 | `DepartmentEmployees` | 35 |
| Q9 | `SeniorEmployees` | **0** (see the note below) |
| Q10 | `TopSalaryEmployees` | 2 (Aman Verma 72,000 and Sanjay Kumar 85,000) |

> 🧐 **Q9 returns 0 rows:** the oldest employee is 36, so nobody is above 40. The view is created correctly and the `SELECT` shows the column headings with no rows. If you want rows in it, add a few employees aged over 40 to the table.
>
> 🧐 **No tied ranks:** every salary in the table is different, so `RANK()` gives 1, 2, 3 ... with no gaps. If two people tied, both would get the same rank and the next rank would be skipped (for example 1, 2, 2, 4).

## 📝 Quick Cheat Sheet

| Keyword | What it does | Example |
|---|---|---|
| `OVER()` | Turns an aggregate into a window function, keeping every row | `AVG(Salary) OVER()` |
| `PARTITION BY` | Splits the rows into groups for the window | `OVER(PARTITION BY Department)` |
| `ORDER BY` (inside `OVER`) | Sets the order used for ranking | `OVER(ORDER BY Salary DESC)` |
| `RANK()` | Position in the order; ties share a rank and leave a gap | `RANK() OVER(...)` |
| `CREATE VIEW` | Saves a query as a virtual table | `CREATE VIEW v AS SELECT ...` |
| `CREATE OR REPLACE VIEW` | Same, but safe to re-run | |
| `SELECT * FROM view` | Reads a view like a normal table | `SELECT * FROM EmployeeDetails` |

## 🎯 What I Learned

- `GROUP BY` collapses rows, but `OVER()` keeps every row and adds the calculation next to it
- `PARTITION BY` is like `GROUP BY` for window functions: each department gets its own average or rank
- `RANK()` leaves gaps after ties, which is different from always counting 1, 2, 3
- A view stores a query, not data, so it always shows the latest rows from `Employees`
- Views are a clean way to share only the columns and rows someone should see

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
