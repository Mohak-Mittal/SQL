<div align="center">

# 🛠️ SQL Assignment 7: CREATE, INSERT, UPDATE and DELETE

### Building a database from scratch and changing its data with DML commands

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Questions](https://img.shields.io/badge/Questions-9%20of%2010-success?style=for-the-badge)
![Records](https://img.shields.io/badge/Records-12-blueviolet?style=for-the-badge)
![Marks](https://img.shields.io/badge/Total%20Marks-30-orange?style=for-the-badge)

</div>

---

## 📌 About

The seventh assignment in my SQL series, and the first one where I create a database myself. Instead of using `CompanyDB`, this one has its own database, **`InstituteDB`**, with a **`Students`** table. I create it, fill it, update it and delete from it, and check the result after every change.

> ⏭️ **Q9 (`ALTER TABLE`) is skipped** because it hasn't been taught yet. Its file is still in the repo with the solution commented out, ready to enable later.

All other queries were tested on a real database and run without errors.

## 🧠 What's Covered

| Section | Concepts | Questions |
|---|---|:---:|
| 🏗️ **A. Create** | `CREATE DATABASE`, `USE`, `CREATE TABLE`, primary key, data types | Q1 – Q2 |
| ➕ **B. Insert & Select** | `INSERT INTO` (one row and many rows), `SELECT` | Q3 – Q5 |
| ✏️ **C. Update** | `UPDATE ... SET ... WHERE` | Q6 – Q7 |
| 🗑️ **D. Delete** | `DELETE FROM ... WHERE` (and the skipped `ALTER TABLE`) | Q8, Q10 (Q9 skipped) |

## 🗂️ Folder Structure

```text
Assignment_7/
├── 00_Setup/                                  # Optional reset: drops InstituteDB to start over
├── 01_Section_A_CREATE_DATABASE_AND_TABLE/    # Q1 – Q2
├── 02_Section_B_INSERT_AND_SELECT/            # Q3 – Q5
├── 03_Section_C_UPDATE/                       # Q6 – Q7
├── 04_Section_D_DELETE_AND_ALTER/             # Q8, Q9 (skipped), Q10
├── Photo/                                     # Output screenshots
├── all_queries.txt                            # All queries in one file
├── run_all.sql                                # Reset + Q1 to Q10 in one go
└── README.md
```

## 🧱 Table Created: `Students`

| Column | Type | Notes |
|---|---|---|
| `StudentID` | `INT` | Primary key |
| `StudentName` | `VARCHAR(100)` | Required |
| `Age` | `INT` | |
| `Course` | `VARCHAR(50)` | Web Development, Data Analytics, Python, Java, Cloud Computing |
| `City` | `VARCHAR(50)` | |
| `Fees` | `DECIMAL(10,2)` | Two decimal places, so a 10% increase stays exact |

## 🚀 How to Run

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` and run it. It resets `InstituteDB` first, so every run starts clean, then runs Q1 to Q10 in order.
   **Or** run the question files one at a time **in order** (Q1 first) with `Ctrl + Enter`, because each question changes the data the next one uses.
3. Take a screenshot of each result and save it in the `Photo` folder.

> ⚠️ **This assignment creates a new database, so your MySQL user needs permission for it.** If you use a non-root user (for example `python_user`), run this once as root:
> ```sql
> GRANT ALL PRIVILEGES ON InstituteDB.* TO 'your_user'@'localhost';
> FLUSH PRIVILEGES;
> ```
> Without it, `CREATE DATABASE InstituteDB` fails with *Error 1044: Access denied*.

> ⚠️ **Safe Update mode:** MySQL Workbench blocks `UPDATE` and `DELETE` statements whose `WHERE` doesn't use a key column (*Error 1175*). Q7 and Q10 filter by `Course`, so those two files switch safe mode off for that one statement and switch it back on straight after. Every statement still has a `WHERE`.

## ✨ Query Highlights

<details>
<summary><b>🏗️ Create (Q1, Q2)</b></summary>

```sql
CREATE DATABASE IF NOT EXISTS InstituteDB;
USE InstituteDB;

CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Age INT,
    Course VARCHAR(50),
    City VARCHAR(50),
    Fees DECIMAL(10,2)
);
```
</details>

<details>
<summary><b>➕ Insert (Q3, Q4)</b></summary>

```sql
-- Q3. One record
INSERT INTO Students (StudentID, StudentName, Age, Course, City, Fees)
VALUES (1, 'Amit Sharma', 21, 'Web Development', 'Delhi', 15000.00);

-- Q4. Many records in a single INSERT
INSERT INTO Students (StudentID, StudentName, Age, Course, City, Fees)
VALUES
(2, 'Rahul Verma', 22, 'Data Analytics', 'Mohali', 12000.00),
(3, 'Priya Singh', 20, 'Python', 'Chandigarh', 10000.00),
-- ... 11 records in total
(12, 'Divya Khanna', 21, 'Web Development', 'Ludhiana', 15000.00);
```
</details>

<details>
<summary><b>✏️ Update (Q6, Q7)</b></summary>

```sql
-- Q6. Change one student's city
UPDATE Students SET City = 'Mohali' WHERE StudentID = 3;

-- Q7. Raise Web Development fees by 10%
UPDATE Students SET Fees = Fees * 1.10 WHERE Course = 'Web Development';
```
</details>

<details>
<summary><b>🗑️ Delete (Q8, Q10)</b></summary>

```sql
-- Q8. Delete one student
DELETE FROM Students WHERE StudentID = 5;

-- Q10. Delete every Python student
DELETE FROM Students WHERE Course = 'Python';
```
</details>

## ✅ Expected Results (to check your screenshots)

| Query | What you should see |
|---|---|
| Q1 | `Current_Database` = **InstituteDB** |
| Q2 | `DESCRIBE` shows 6 columns, with `StudentID` as the primary key |
| Q3 | 1 row: Amit Sharma |
| Q4 | `Total_Students` = **12** (1 from Q3 + 11 from this query) |
| Q5 | **12** rows |
| Q6 | StudentID 3 (Priya Singh): city is now **Mohali** (was Chandigarh) |
| Q7 | 4 Web Development students (IDs 1, 4, 8, 12): fees **16500.00** (was 15000.00) |
| Q8 | **11** rows left, StudentID 5 (Karan Mehta) is gone |
| Q9 | ⏭️ Skipped |
| Q10 | 3 Python students removed (IDs 3, 6, 10), **8** rows left: IDs 1, 2, 4, 7, 8, 9, 11, 12 |

## 📝 Quick Cheat Sheet

| Command | What it does | Example |
|---|---|---|
| `CREATE DATABASE` | Makes a new database | `CREATE DATABASE InstituteDB;` |
| `USE` | Selects the database to work in | `USE InstituteDB;` |
| `CREATE TABLE` | Makes a new table | `CREATE TABLE Students (...)` |
| `INSERT INTO` | Adds rows | `INSERT INTO Students (...) VALUES (...)` |
| `UPDATE ... SET` | Changes existing rows | `UPDATE Students SET City = 'Mohali' WHERE StudentID = 3;` |
| `DELETE FROM` | Removes rows | `DELETE FROM Students WHERE StudentID = 5;` |
| `WHERE` | Limits which rows are changed | `WHERE Course = 'Python'` |

## 🎯 What I Learned

- `UPDATE` and `DELETE` without a `WHERE` change **every** row, so a `WHERE` is a must
- A multi-row `INSERT` is faster and cleaner than many separate inserts
- Checking with `SELECT` after each change shows exactly what the command did
- `DECIMAL` is the right type for money, and `Fees * 1.10` stays exact
- Workbench's Safe Update mode protects against accidental mass changes, so I turn it off only for one statement at a time

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
