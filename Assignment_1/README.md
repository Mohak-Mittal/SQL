<div align="center">

# 🗄️ SQL Basics: CompanyDB

### 20 queries. 35 employees. One clean MySQL database.

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-20-success?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-35-blueviolet?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

*A hands-on walkthrough of the core SQL filtering toolkit: `SELECT`, `WHERE`, `AND / OR / NOT`, `IN`, `LIKE`, `BETWEEN` and `AS`.*

</div>

---

## 📌 About

This repo holds my **Basic SQL Queries** assignment (40 marks, 20 questions). I built a `CompanyDB` database with an `Employees` table of 35 records, then wrote queries that slice the data in different ways: by department, city, salary, age and name patterns.

Everything is plain, readable MySQL, so you can clone it, run it and play with the data.

## 🧠 What's Covered

| Section | Concepts | Questions |
|---|---|:---:|
| 🔍 **A. Select & Where** | `SELECT`, `FROM`, `WHERE` | Q1 – Q5 |
| 🔀 **B. Logic Operators** | `AND`, `OR`, `NOT` | Q6 – Q10 |
| 📋 **C. Lists** | `IN`, `NOT IN` | Q11 – Q13 |
| 🔤 **D. Pattern Matching** | `LIKE`, `%` wildcard | Q14 – Q16 |
| 📏 **E. Ranges & Aliases** | `BETWEEN`, `AS` | Q17 – Q20 |

## 🧱 Database Schema

**Database:** `CompanyDB` · **Table:** `Employees`

| Column | Type | Notes |
|---|---|---|
| `Emp_ID` | `INT` | Primary key |
| `Emp_Name` | `VARCHAR(100)` | Full name |
| `Department` | `VARCHAR(50)` | IT, HR, Finance, Sales, Marketing, Support |
| `City` | `VARCHAR(50)` | Delhi, Mumbai, Chandigarh, Pune and more |
| `Salary` | `INT` | Monthly salary |
| `Age` | `INT` | Age in years |
| `Gender` | `VARCHAR(20)` | Male / Female |
| `Experience` | `INT` | Years of experience |

## 🚀 Getting Started

**Requirements:** MySQL 8.0+ and MySQL Workbench (or any MySQL client).

```bash
# 1. Clone the repo
git clone https://github.com/Mohak-Mittal/SQL.git
cd SQL
```

1. Open MySQL Workbench and connect to your local server.
2. Open the `.sql` file from this repo.
3. Run the **setup section** first. It creates `CompanyDB`, the `Employees` table and inserts all 35 records.
4. Run the queries one at a time with `Ctrl + Enter` and check the result grid.

> 💡 The setup uses `DROP TABLE IF EXISTS`, so you can re-run it any time for a fresh start.

> ⚠️ **Using a non-root MySQL user?** Ask root to grant access first:
> ```sql
> GRANT ALL PRIVILEGES ON CompanyDB.* TO 'your_user'@'localhost';
> FLUSH PRIVILEGES;
> ```

## ✨ Query Highlights

<details>
<summary><b>🔍 Section A: SELECT, FROM & WHERE</b></summary>

```sql
-- Q3. Salary greater than 30000
SELECT * FROM Employees
WHERE Salary > 30000;

-- Q5. Age less than 25
SELECT * FROM Employees
WHERE Age < 25;
```
</details>

<details>
<summary><b>🔀 Section B: AND, OR & NOT</b></summary>

```sql
-- Q6. IT employees earning more than 40000
SELECT * FROM Employees
WHERE Department = 'IT' AND Salary > 40000;

-- Q9. Everyone outside IT
SELECT * FROM Employees
WHERE NOT Department = 'IT';

-- Q10. Salary below 25000 or above 60000
SELECT * FROM Employees
WHERE Salary < 25000 OR Salary > 60000;
```
</details>

<details>
<summary><b>📋 Section C: IN & NOT IN</b></summary>

```sql
-- Q11. IT, HR or Sales
SELECT * FROM Employees
WHERE Department IN ('IT', 'HR', 'Sales');

-- Q13. Everyone except HR and Finance
SELECT * FROM Employees
WHERE Department NOT IN ('HR', 'Finance');
```
</details>

<details>
<summary><b>🔤 Section D: LIKE</b></summary>

```sql
-- Q14. Names starting with A
SELECT * FROM Employees WHERE Emp_Name LIKE 'A%';

-- Q15. Names ending with a
SELECT * FROM Employees WHERE Emp_Name LIKE '%a';

-- Q16. Names containing n
SELECT * FROM Employees WHERE Emp_Name LIKE '%n%';
```
</details>

<details>
<summary><b>📏 Section E: BETWEEN & AS</b></summary>

```sql
-- Q17. Salary from 30000 to 60000 (inclusive)
SELECT * FROM Employees
WHERE Salary BETWEEN 30000 AND 60000;

-- Q20. Aliases plus a range filter
SELECT Emp_Name AS Employee_Name,
       Department,
       Salary   AS Employee_Salary
FROM Employees
WHERE Salary BETWEEN 25000 AND 50000;
```
</details>

## 📝 Quick Cheat Sheet

| Operator | What it does | Example |
|---|---|---|
| `WHERE` | Filters rows | `WHERE Age < 25` |
| `AND` | Both conditions must be true | `Department = 'IT' AND Salary > 40000` |
| `OR` | At least one must be true | `Department = 'HR' OR Department = 'Finance'` |
| `NOT` | Flips a condition | `NOT Department = 'IT'` |
| `IN` | Matches any value in a list | `City IN ('Delhi', 'Mumbai')` |
| `LIKE` | Pattern match (`%` = any characters) | `Emp_Name LIKE 'A%'` |
| `BETWEEN` | Inclusive range | `Salary BETWEEN 30000 AND 60000` |
| `AS` | Renames a column in the output | `Salary AS Monthly_Salary` |

## 🎯 What I Learned

- How `AND`, `OR` and `NOT` combine to build precise filters
- Why `BETWEEN` includes both boundary values
- How `LIKE` wildcards (`%`) match the start, end or middle of a string
- How `AS` aliases make result columns clearer
- How MySQL user privileges work (`GRANT`, `FLUSH PRIVILEGES`)

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
