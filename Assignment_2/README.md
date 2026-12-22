<div align="center">

# 🧮 SQL Assignment 2: Functions and Clauses

### Sorting, aggregating, text functions and grouping on `CompanyDB`

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Queries](https://img.shields.io/badge/Queries-20-success?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-35-blueviolet?style=for-the-badge)
![Marks](https://img.shields.io/badge/Total%20Marks-20-orange?style=for-the-badge)

</div>

---

## 📌 About

This is the second assignment in my SQL series. It reuses the same **`CompanyDB`** database and **`Employees`** table from [Assignment 1](../Assignment_1), and adds a new **`Email`** column (required by this assignment).

All 20 queries were tested on a real database. Every one runs without errors.

## 🧠 What's Covered

| Section | Concepts | Questions |
|---|---|:---:|
| 📊 **A. Sorting & Aggregates** | `ORDER BY`, `SUM()`, `MIN()`, `MAX()` | Q1 – Q5 |
| 🔠 **B. Case, Limit, Count, Distinct** | `UPPER()`, `LOWER()`, `LIMIT`, `COUNT()`, `DISTINCT` | Q6 – Q10 |
| ✂️ **C. String Functions & Round** | `LENGTH()`, `CONCAT()`, `REPLACE()`, `TRIM()`, `ROUND()` | Q11 – Q15 |
| 🏆 **D. Alias, Top N & Group By** | `AS`, `ORDER BY` + `LIMIT`, `GROUP BY` with `COUNT / SUM / MIN / MAX` | Q16 – Q20 |

## 🗂️ Folder Structure

```text
Assignment_2/
├── 00_Setup/                                  # Creates/updates the Employees table (+ Email column)
├── 01_Section_A_ORDER_BY_AND_AGGREGATES/      # Q1 – Q5
├── 02_Section_B_UPPER_LOWER_LIMIT_COUNT_DISTINCT/   # Q6 – Q10
├── 03_Section_C_STRING_FUNCTIONS_AND_ROUND/   # Q11 – Q15
├── 04_Section_D_ALIAS_TOP_N_GROUP_BY/         # Q16 – Q20
├── Photo/                                     # Output screenshots
├── all_queries.txt                            # All 20 queries in one file
├── run_all.sql                                # Setup + all 20 queries in one go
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
| `Email` | `VARCHAR(100)` | Email ✨ *new column* |
| `Gender`, `Experience` | `VARCHAR(20)`, `INT` | extra columns from Assignment 1 |

> Emails are generated from the names, e.g. `Aarav Sharma` → `aarav.sharma@company.com`.

## 🚀 How to Run

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` and run it. It sets everything up and runs all 20 queries.
   **Or** run `00_Setup/00_setup.sql` first, then run each `Q__.sql` file with `Ctrl + Enter`.
3. Take a screenshot of each result and save it in the `Photo` folder.

> 💡 The setup is safe to run more than once. It never drops your table, and it works whether or not Assignment 1 was already run.

> ⚠️ **Non-root MySQL user?** Ask root to run:
> ```sql
> GRANT ALL PRIVILEGES ON CompanyDB.* TO 'your_user'@'localhost';
> FLUSH PRIVILEGES;
> ```

## ✨ Query Highlights

<details>
<summary><b>📊 Section A: ORDER BY & Aggregates</b></summary>

```sql
-- Q1. Ascending salary
SELECT * FROM Employees ORDER BY Salary ASC;

-- Q3. Total salary
SELECT SUM(Salary) AS Total_Salary FROM Employees;

-- Q4 and Q5. Lowest and highest salary
SELECT MIN(Salary) AS Minimum_Salary FROM Employees;
SELECT MAX(Salary) AS Maximum_Salary FROM Employees;
```
</details>

<details>
<summary><b>🔠 Section B: UPPER, LOWER, LIMIT, COUNT, DISTINCT</b></summary>

```sql
-- Q6. Names in uppercase
SELECT UPPER(Emp_Name) AS Name_Uppercase FROM Employees;

-- Q8. First 5 records
SELECT * FROM Employees LIMIT 5;

-- Q10. Unique departments
SELECT DISTINCT Department FROM Employees;
```
</details>

<details>
<summary><b>✂️ Section C: String Functions & ROUND</b></summary>

```sql
-- Q12. Name and city in one column
SELECT CONCAT(Emp_Name, ' - ', City) AS Name_And_City FROM Employees;

-- Q13. Replace Delhi with New Delhi (display only, data unchanged)
SELECT Emp_Name, City, REPLACE(City, 'Delhi', 'New Delhi') AS Updated_City
FROM Employees;

-- Q14. Remove extra spaces
SELECT Emp_Name, TRIM(Emp_Name) AS Trimmed_Name FROM Employees;
```
</details>

<details>
<summary><b>🏆 Section D: Alias, Top N & GROUP BY</b></summary>

```sql
-- Q17. Top 3 highest-paid employees
SELECT * FROM Employees ORDER BY Salary DESC LIMIT 3;

-- Q18. Employees per department
SELECT Department, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;

-- Q20. Min and max salary per department
SELECT Department,
       MIN(Salary) AS Minimum_Salary,
       MAX(Salary) AS Maximum_Salary
FROM Employees
GROUP BY Department;
```
</details>

## ✅ Expected Results (to check your screenshots)

| Query | Expected output |
|---|---|
| Q1, Q2, Q6, Q7, Q11, Q12, Q13, Q14, Q15, Q16 | 35 rows |
| Q3 | Total salary = **1,547,500** |
| Q4 | Minimum salary = **19,000** |
| Q5 | Maximum salary = **85,000** |
| Q8 | 5 rows |
| Q9 | **35** employees |
| Q10 | 6 departments: IT, HR, Finance, Sales, Marketing, Support |
| Q17 | Sanjay Kumar (85,000), Aman Verma (72,000), Ishita Roy (68,000) |
| Q13 | 10 rows show *New Delhi* (every employee in Delhi) |

**Q18, Q19, Q20 (per department)**

| Department | Employees (Q18) | Total Salary (Q19) | Min Salary (Q20) | Max Salary (Q20) |
|---|:-:|--:|--:|--:|
| Finance | 6 | 312,000 | 25,000 | 68,000 |
| HR | 6 | 222,000 | 24,000 | 56,000 |
| IT | 10 | 509,000 | 19,000 | 85,000 |
| Marketing | 4 | 166,500 | 31,000 | 51,000 |
| Sales | 6 | 217,000 | 23,000 | 61,000 |
| Support | 3 | 121,000 | 22,000 | 65,000 |

## 📝 Quick Cheat Sheet

| Function / Clause | What it does | Example |
|---|---|---|
| `ORDER BY` | Sorts rows (`ASC` / `DESC`) | `ORDER BY Salary DESC` |
| `SUM()` `MIN()` `MAX()` `COUNT()` | Aggregate calculations | `SUM(Salary)` |
| `DISTINCT` | Removes duplicate values | `SELECT DISTINCT Department` |
| `LIMIT` | Returns only the first N rows | `LIMIT 5` |
| `UPPER()` `LOWER()` | Changes text case | `UPPER(Emp_Name)` |
| `LENGTH()` | Counts characters | `LENGTH(Emp_Name)` |
| `CONCAT()` | Joins text together | `CONCAT(Emp_Name, ' - ', City)` |
| `REPLACE()` | Swaps part of a text | `REPLACE(City, 'Delhi', 'New Delhi')` |
| `TRIM()` | Removes spaces at both ends | `TRIM(Emp_Name)` |
| `ROUND()` | Rounds a number | `ROUND(Salary)` |
| `GROUP BY` | Groups rows for aggregates | `GROUP BY Department` |
| `AS` | Renames a column in the output | `Salary AS Monthly_Salary` |

## 🎯 What I Learned

- How `ORDER BY` + `LIMIT` gives top-N results
- How aggregate functions summarise a whole table, or one group at a time with `GROUP BY`
- How text functions (`UPPER`, `LOWER`, `LENGTH`, `CONCAT`, `REPLACE`, `TRIM`) clean and reshape output
- Why `REPLACE()` in a `SELECT` changes only the display, not the stored data

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
