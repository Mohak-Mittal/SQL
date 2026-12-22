<div align="center">

# 📅 SQL Assignment 3: GROUP BY, Date Functions and Other Functions

### Grouping, dates, rounding and NULL handling on `CompanyDB`

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Queries](https://img.shields.io/badge/Queries-15-success?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-35-blueviolet?style=for-the-badge)
![Marks](https://img.shields.io/badge/Total%20Marks-30-orange?style=for-the-badge)

</div>

---

## 📌 About

The third assignment in my SQL series. It reuses the same **`CompanyDB`** database and **`Employees`** table from [Assignment 1](../Assignment_1) and [Assignment 2](../Assignment_2), and adds three new columns this assignment needs: **`JoiningDate`**, **`DateOfBirth`** and **`Bonus`**.

All 15 queries were tested on a real database. Every one runs without errors.

## 🧠 What's Covered

| Section | Concepts | Questions |
|---|---|:---:|
| 📊 **A. GROUP BY & Aggregates** | `GROUP BY`, `SUM()`, `COUNT()`, `AVG()`, `MAX()`, `MIN()` | Q1 – Q4 |
| ↕️ **B. ORDER BY** | `ORDER BY` (ascending and descending) | Q5 – Q6 |
| 📅 **C. Date Functions** | `YEAR()`, `MONTH()`, `CURDATE()`, `DATEDIFF()` | Q7 – Q10 |
| 🔢 **D. FLOOR, CEIL & NULL** | `FLOOR()`, `CEIL()`, `IS NULL`, `IS NOT NULL` | Q11 – Q14 |
| 🏆 **E. GROUP BY + ORDER BY** | `GROUP BY` with `ORDER BY` on an aggregate | Q15 |

## 🗂️ Folder Structure

```text
Assignment_3/
├── 00_Setup/                            # Adds JoiningDate, DateOfBirth, Bonus to Employees
├── 01_Section_A_GROUP_BY_AGGREGATES/    # Q1 – Q4
├── 02_Section_B_ORDER_BY/               # Q5 – Q6
├── 03_Section_C_DATE_FUNCTIONS/         # Q7 – Q10
├── 04_Section_D_FLOOR_CEIL_NULL/        # Q11 – Q14
├── 05_Section_E_GROUP_BY_ORDER_BY/      # Q15
├── Photo/                               # Output screenshots
├── all_queries.txt                      # All 15 queries in one file
├── run_all.sql                          # Setup + all 15 queries in one go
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
| `JoiningDate` | `DATE` | JoiningDate ✨ *new* |
| `DateOfBirth` | `DATE` | DateOfBirth ✨ *new* |
| `Bonus` | `DECIMAL(10,2)` | Bonus ✨ *new* (NULL for 11 employees) |
| `Age`, `Gender`, `Experience` | | extra columns from Assignment 1 |

> Dates are realistic: every joining date is in the past and matches the employee's `Experience`, and every date of birth matches their `Age`.

## 🚀 How to Run

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` and run it. It sets everything up and runs all 15 queries.
   **Or** run `00_Setup/00_setup.sql` first, then run each `Q__.sql` file with `Ctrl + Enter`.
3. Take a screenshot of each result and save it in the `Photo` folder.

> 💡 The setup is safe to run more than once. It never drops your table, and it works whether or not Assignments 1 and 2 were already run.

> ⚠️ **Non-root MySQL user?** Ask root to run:
> ```sql
> GRANT ALL PRIVILEGES ON CompanyDB.* TO 'your_user'@'localhost';
> FLUSH PRIVILEGES;
> ```

## ✨ Query Highlights

<details>
<summary><b>📊 Section A: GROUP BY & Aggregates</b></summary>

```sql
-- Q1. Total salary per department
SELECT Department, SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department;

-- Q3. Average salary per department
SELECT Department, AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department;
```
</details>

<details>
<summary><b>📅 Section C: Date Functions</b></summary>

```sql
-- Q7. Year of joining
SELECT Emp_Name, JoiningDate, YEAR(JoiningDate) AS Joining_Year
FROM Employees;

-- Q10. Days worked in the company
SELECT Emp_Name, JoiningDate,
       DATEDIFF(CURDATE(), JoiningDate) AS Days_Worked
FROM Employees;
```
</details>

<details>
<summary><b>🔢 Section D: FLOOR, CEIL & NULL</b></summary>

```sql
-- Q11. Round down
SELECT Emp_Name, Salary, FLOOR(Salary) AS Floor_Salary FROM Employees;

-- Q13. Employees with no bonus
SELECT * FROM Employees WHERE Bonus IS NULL;

-- Q14. Employees with a bonus
SELECT * FROM Employees WHERE Bonus IS NOT NULL;
```
</details>

<details>
<summary><b>🏆 Section E: GROUP BY + ORDER BY</b></summary>

```sql
-- Q15. Departments ranked by total salary
SELECT Department, SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department
ORDER BY Total_Salary DESC;
```
</details>

## ✅ Expected Results (to check your screenshots)

| Query | Expected output |
|---|---|
| Q5, Q6, Q7, Q8, Q10, Q11, Q12 | 35 rows |
| Q9 | 1 row: today's date |
| Q10 | `Days_Worked` grows every day, so it depends on when you run it |
| Q13 | **11** employees with a NULL bonus |
| Q14 | **24** employees with a bonus |
| Q5 | First row: Sanjay Kumar (joined 2015-04-22), last row: joined 2025-10-08 |

**Q1 to Q4 and Q15 (per department)**

| Department | Employees (Q2) | Total Salary (Q1, Q15) | Average Salary (Q3) | Max (Q4) | Min (Q4) |
|---|:-:|--:|--:|--:|--:|
| IT | 10 | 509,000 | 50,900.00 | 85,000 | 19,000 |
| Finance | 6 | 312,000 | 52,000.00 | 68,000 | 25,000 |
| HR | 6 | 222,000 | 37,000.00 | 56,000 | 24,000 |
| Sales | 6 | 217,000 | 36,166.67 | 61,000 | 23,000 |
| Marketing | 4 | 166,500 | 41,625.00 | 51,000 | 31,000 |
| Support | 3 | 121,000 | 40,333.33 | 65,000 | 22,000 |

> Q15 shows the departments in exactly this order (highest total salary first).

## 📝 Quick Cheat Sheet

| Function / Clause | What it does | Example |
|---|---|---|
| `GROUP BY` | Groups rows so aggregates work per group | `GROUP BY Department` |
| `SUM()` `AVG()` `MAX()` `MIN()` `COUNT()` | Aggregate calculations | `AVG(Salary)` |
| `ORDER BY` | Sorts rows (`ASC` / `DESC`) | `ORDER BY JoiningDate ASC` |
| `YEAR()` `MONTH()` | Pulls a part out of a date | `YEAR(JoiningDate)` |
| `CURDATE()` | Today's date | `SELECT CURDATE()` |
| `DATEDIFF()` | Days between two dates | `DATEDIFF(CURDATE(), JoiningDate)` |
| `FLOOR()` | Rounds down | `FLOOR(Bonus)` |
| `CEIL()` | Rounds up | `CEIL(Bonus)` |
| `IS NULL` / `IS NOT NULL` | Tests for missing values | `WHERE Bonus IS NULL` |

## 🎯 What I Learned

- `GROUP BY` lets one query summarise every department at once
- `NULL` means "no value", so it must be tested with `IS NULL`, never `= NULL`
- `DATEDIFF()` with `CURDATE()` turns a joining date into days of service
- `FLOOR()` always rounds down and `CEIL()` always rounds up, even for negatives and decimals
- You can sort by an aggregate by using its alias in `ORDER BY`

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
