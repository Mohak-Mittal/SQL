<div align="center">

# 🔗 SQL Assignment 4: Joins

### INNER JOIN, LEFT JOIN and RIGHT JOIN on `Students` and `Courses`

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Queries](https://img.shields.io/badge/Queries-10-success?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-2-blueviolet?style=for-the-badge)
![Marks](https://img.shields.io/badge/Total%20Marks-30-orange?style=for-the-badge)

</div>

---

## 📌 About

The fourth assignment in my SQL series, and the first one on **joins**. It lives in the same **`CompanyDB`** database as the earlier assignments, with two new tables: **`Students`** and **`Courses`**, filled with exactly the records given in the assignment.

All 10 queries were tested on a real database. Every one runs without errors.

## 🧠 What's Covered

| Section | Concepts | Questions |
|---|---|:---:|
| 🤝 **A. INNER JOIN** | Only the rows that match in both tables | Q1 – Q2 |
| ⬅️ **B. LEFT JOIN** | Every student, matched or not | Q3 – Q4 |
| ➡️ **C. RIGHT JOIN** | Every course, matched or not | Q5 – Q6 |
| 🔍 **D. Finding Unmatched Rows** | `LEFT JOIN` / `RIGHT JOIN` + `IS NULL` | Q7 – Q8 |
| 🧩 **E. Combined** | `INNER JOIN`, then `LEFT JOIN` and `RIGHT JOIN` as separate queries | Q9 – Q10 |

## 🗂️ Folder Structure

```text
Assignment_4/
├── 00_Setup/                                  # Creates the Students and Courses tables + data
├── 01_Section_A_INNER_JOIN/                   # Q1 – Q2
├── 02_Section_B_LEFT_JOIN/                    # Q3 – Q4
├── 03_Section_C_RIGHT_JOIN/                   # Q5 – Q6
├── 04_Section_D_FIND_UNMATCHED_IS_NULL/       # Q7 – Q8
├── 05_Section_E_INNER_AND_LEFT_RIGHT_COMBINED/  # Q9 – Q10
├── Photo/                                     # Output screenshots
├── all_queries.txt                            # All 10 queries in one file
├── run_all.sql                                # Setup + all 10 queries in one go
└── README.md
```

## 🧱 Tables Used

**`Students`**

| StudentID | StudentName | City | CourseID |
|:-:|---|---|:-:|
| 1 | Amit | Delhi | 101 |
| 2 | Rahul | Mohali | 102 |
| 3 | Priya | Chandigarh | 103 |
| 4 | Neha | Delhi | 104 |
| 5 | Karan | Ludhiana | 105 |
| 6 | Simran | Amritsar | NULL |

**`Courses`**

| CourseID | CourseName | Fees |
|:-:|---|--:|
| 101 | Web Development | 15000 |
| 102 | Data Analytics | 12000 |
| 103 | Python | 10000 |
| 106 | Java | 18000 |
| 107 | Cloud Computing | 20000 |

> 💡 There is **no foreign key on purpose**. Neha and Karan use CourseIDs (104, 105) that don't exist in `Courses`, and Java and Cloud Computing have no students. These unmatched rows are what make the LEFT and RIGHT joins interesting.

## 🚀 How to Run

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` and run it. It sets everything up and runs all 10 queries.
   **Or** run `00_Setup/00_setup.sql` first, then run each `Q__.sql` file with `Ctrl + Enter`.
3. Take a screenshot of each result and save it in the `Photo` folder.

> 💡 The setup is safe to run more than once. It only drops and re-creates `Students` and `Courses`. Your `Employees` table from the other assignments is never touched.

> ⚠️ **Non-root MySQL user?** Ask root to run:
> ```sql
> GRANT ALL PRIVILEGES ON CompanyDB.* TO 'your_user'@'localhost';
> FLUSH PRIVILEGES;
> ```

## ✨ Query Highlights

<details>
<summary><b>🤝 INNER JOIN (Q1, Q2, Q9)</b></summary>

```sql
SELECT s.StudentID, s.StudentName, c.CourseName, c.Fees
FROM Students s
INNER JOIN Courses c
    ON s.CourseID = c.CourseID;
```
</details>

<details>
<summary><b>⬅️ LEFT JOIN (Q3, Q4)</b></summary>

```sql
SELECT s.StudentID, s.StudentName, s.City, s.CourseID, c.CourseName, c.Fees
FROM Students s
LEFT JOIN Courses c
    ON s.CourseID = c.CourseID;
```
</details>

<details>
<summary><b>➡️ RIGHT JOIN (Q5, Q6)</b></summary>

```sql
SELECT c.CourseID, c.CourseName, c.Fees, s.StudentID, s.StudentName
FROM Students s
RIGHT JOIN Courses c
    ON s.CourseID = c.CourseID;
```
</details>

<details>
<summary><b>🔍 Finding unmatched rows (Q7, Q8)</b></summary>

```sql
-- Q7. Students with no matching course
SELECT s.StudentID, s.StudentName, s.City, s.CourseID
FROM Students s
LEFT JOIN Courses c ON s.CourseID = c.CourseID
WHERE c.CourseID IS NULL;

-- Q8. Courses with no students
SELECT c.CourseID, c.CourseName, c.Fees
FROM Students s
RIGHT JOIN Courses c ON s.CourseID = c.CourseID
WHERE s.StudentID IS NULL;
```
</details>

## ✅ Expected Results (to check your screenshots)

| Query | Rows | What you should see |
|---|:-:|---|
| Q1 | 3 | Amit, Rahul, Priya with their courses |
| Q2 | 3 | Same 3 students with StudentID, CourseName, Fees |
| Q3 | 6 | All students; Neha, Karan and Simran have `NULL` as CourseName |
| Q4 | 6 | All students with City, CourseID, CourseName, Fees |
| Q5 | 5 | All courses; Java and Cloud Computing have `NULL` as StudentName |
| Q6 | 5 | All courses with Fees and student details |
| Q7 | 3 | Neha, Karan, Simran |
| Q7 (extra demo) | 1 | Simran only |
| Q8 | 2 | Java (18000), Cloud Computing (20000) |
| Q9 | 3 | Amit, Rahul, Priya with course and fees |
| Q10 (LEFT JOIN) | 6 | Every student |
| Q10 (RIGHT JOIN) | 5 | Every course |
| Q10 (extra demo) | 8 | All students and all courses together |

> 🧐 **Why Q7 returns 3 students:** Simran has no course at all (`NULL`). Neha and Karan picked CourseIDs 104 and 105, which don't exist in `Courses`, so the join finds no match for them either. The extra query under Q7 shows only the student with no course selected.

## 📝 Quick Cheat Sheet

| Join | Returns | Unmatched rows |
|---|---|---|
| `INNER JOIN` | Only rows that match in both tables | Dropped |
| `LEFT JOIN` | All rows from the left table (`Students`) | Right side shows `NULL` |
| `RIGHT JOIN` | All rows from the right table (`Courses`) | Left side shows `NULL` |
| `... WHERE x IS NULL` | Only the unmatched rows | Used to find missing matches |

| Part | Meaning |
|---|---|
| `ON s.CourseID = c.CourseID` | The rule that links a student row to a course row |
| `s` and `c` | Short aliases for `Students` and `Courses` |

## 🎯 What I Learned

- `INNER JOIN` keeps only matching rows, while `LEFT` and `RIGHT` joins keep every row from one side
- Unmatched rows come back with `NULL`, and `IS NULL` is how to find them
- The `ON` condition decides which rows match, so it has to use the linking column from both tables
- MySQL has no `FULL JOIN`, but a `LEFT JOIN` + `RIGHT JOIN` joined with `UNION` does the same job
- A column can look related (like `CourseID` 104) and still have no match in the other table

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
