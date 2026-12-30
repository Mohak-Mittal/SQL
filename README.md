<div align="center">

# 🗄️ SQL Assignments

### My SQL learning journey, one assignment at a time

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge)
![Assignments](https://img.shields.io/badge/Assignments-7-success?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-In%20Progress-blueviolet?style=for-the-badge)

</div>

---

## 📌 About This Repository

This repository holds all my **SQL assignments**. Each assignment lives in its own folder with the setup script, the solved queries (organised by topic), the full query file and screenshots of the output.

I'm learning SQL as part of my data analytics training, and this repo is where I keep my work in one place. New assignments will be added here as I complete them.

## 📚 Assignments

| # | Assignment | Topics | Questions | Status |
|:-:|---|---|:-:|:-:|
| 1 | [**Assignment_1**: Basic SQL Queries](./Assignment_1) | `SELECT`, `WHERE`, `AND / OR / NOT`, `IN`, `LIKE`, `BETWEEN`, `AS` | 20 | ✅ Done |
| 2 | [**Assignment_2**: Functions and Clauses](./Assignment_2) | `ORDER BY`, `SUM / MIN / MAX / COUNT`, `DISTINCT`, `LIMIT`, `UPPER / LOWER`, `LENGTH`, `CONCAT`, `REPLACE`, `TRIM`, `ROUND`, `GROUP BY` | 20 | ✅ Done |
| 3 | [**Assignment_3**: GROUP BY & Date Functions](./Assignment_3) | `GROUP BY`, `AVG`, `YEAR / MONTH`, `CURDATE`, `DATEDIFF`, `FLOOR / CEIL`, `IS NULL`, `ORDER BY` | 15 | ✅ Done |
| 4 | [**Assignment_4**: Joins](./Assignment_4) | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `ON`, `IS NULL`, table relationships | 10 | ✅ Done |
| 5 | [**Assignment_5**: CASE Operators & CTE](./Assignment_5) | `CASE / WHEN / THEN / ELSE / END`, `WITH` (CTE), CTE with `WHERE` and aggregates | 10 | ✅ Done |
| 6 | [**Assignment_6**: OVER(), RANK() & Views](./Assignment_6) | `AVG / SUM OVER()`, `PARTITION BY`, `RANK()`, `CREATE VIEW` | 10 | ✅ Done |
| 7 | [**Assignment_7**: CREATE, INSERT, UPDATE & DELETE](./Assignment_7) | `CREATE DATABASE / TABLE`, `INSERT INTO`, `UPDATE`, `DELETE` (own database: `InstituteDB`) | 9 | ✅ Done |
| 8 | Assignment_8 | Coming soon | – | ⏳ Upcoming |

## 🗂️ Repository Structure

```text
SQL/
├── Assignment_1/                    # Basic SQL Queries (20 questions)
│   ├── 00_Setup/                    # Creates CompanyDB, Employees table, 35 records
│   ├── 01_Section_A_SELECT_FROM_WHERE/
│   ├── 02_Section_B_AND_OR_NOT/
│   ├── 03_Section_C_IN_NOT_IN/
│   ├── 04_Section_D_LIKE/
│   ├── 05_Section_E_BETWEEN_AS/
│   ├── Photo/                       # Output screenshots
│   ├── all_queries.txt              # All 20 queries in one file
│   ├── run_all.sql                  # Run everything in one go
│   └── README.md                    # Details of Assignment 1
│
├── Assignment_2/                    # Functions and Clauses (20 questions)
│   ├── 00_Setup/                    # Reuses CompanyDB, adds the Email column
│   ├── 01_Section_A_ORDER_BY_AND_AGGREGATES/
│   ├── 02_Section_B_UPPER_LOWER_LIMIT_COUNT_DISTINCT/
│   ├── 03_Section_C_STRING_FUNCTIONS_AND_ROUND/
│   ├── 04_Section_D_ALIAS_TOP_N_GROUP_BY/
│   ├── Photo/                       # Output screenshots
│   ├── all_queries.txt              # All 20 queries in one file
│   ├── run_all.sql                  # Run everything in one go
│   └── README.md                    # Details of Assignment 2
│
├── Assignment_3/                    # GROUP BY, Date Functions and more (15 questions)
│   ├── 00_Setup/                    # Reuses CompanyDB, adds JoiningDate, DateOfBirth, Bonus
│   ├── 01_Section_A_GROUP_BY_AGGREGATES/
│   ├── 02_Section_B_ORDER_BY/
│   ├── 03_Section_C_DATE_FUNCTIONS/
│   ├── 04_Section_D_FLOOR_CEIL_NULL/
│   ├── 05_Section_E_GROUP_BY_ORDER_BY/
│   ├── Photo/                       # Output screenshots
│   ├── all_queries.txt              # All 15 queries in one file
│   ├── run_all.sql                  # Run everything in one go
│   └── README.md                    # Details of Assignment 3
│
├── Assignment_4/                    # Joins (10 questions)
│   ├── 00_Setup/                    # Creates the Students and Courses tables
│   ├── 01_Section_A_INNER_JOIN/
│   ├── 02_Section_B_LEFT_JOIN/
│   ├── 03_Section_C_RIGHT_JOIN/
│   ├── 04_Section_D_FIND_UNMATCHED_IS_NULL/
│   ├── 05_Section_E_INNER_AND_LEFT_RIGHT_COMBINED/
│   ├── Photo/                       # Output screenshots
│   ├── all_queries.txt              # All 10 queries in one file
│   ├── run_all.sql                  # Run everything in one go
│   └── README.md                    # Details of Assignment 4
│
├── Assignment_5/                    # CASE Operators and CTE (10 questions)
│   ├── 00_Setup/                    # Reuses Employees, makes sure JoiningDate exists
│   ├── 01_Part_A_CASE_STATEMENT/
│   ├── 02_Part_B_CTE/
│   ├── Photo/                       # Output screenshots
│   ├── all_queries.txt              # All 10 queries in one file
│   ├── run_all.sql                  # Run everything in one go
│   └── README.md                    # Details of Assignment 5
│
├── Assignment_6/                    # OVER(), RANK() and CREATE VIEW (10 questions)
│   ├── 00_Setup/                    # Reuses Employees (no new columns)
│   ├── 01_Part_A_OVER_AND_RANK/
│   ├── 02_Part_B_CREATE_VIEW/
│   ├── Photo/                       # Output screenshots
│   ├── all_queries.txt              # All 10 queries in one file
│   ├── run_all.sql                  # Run everything in one go
│   └── README.md                    # Details of Assignment 6
│
└── Assignment_7/                    # CREATE, INSERT, UPDATE and DELETE (own database)
    ├── 00_Setup/                    # Optional reset of InstituteDB
    ├── 01_Section_A_CREATE_DATABASE_AND_TABLE/
    ├── 02_Section_B_INSERT_AND_SELECT/
    ├── 03_Section_C_UPDATE/
    ├── 04_Section_D_DELETE_AND_ALTER/
    ├── Photo/                       # Output screenshots
    ├── all_queries.txt              # All queries in one file
    ├── run_all.sql                  # Run everything in one go
    └── README.md                    # Details of Assignment 7
```

## 🚀 How to Run

**Requirements:** MySQL 8.0+ and MySQL Workbench (or any MySQL client).

```bash
# 1. Clone the repo
git clone https://github.com/Mohak-Mittal/SQL.git
cd SQL/Assignment_1   # or Assignment_2 to 7
```

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` from the assignment you want. It sets up the database and runs every query. **Or** open the file in `00_Setup` first and then the section folders one by one.
3. Check the results against the screenshots in the `Photo` folder.

> 🔗 Assignments 1 to 6 share the same `CompanyDB` database (mostly the `Employees` table). Assignments 2 and 3 add new columns (`Email`, `JoiningDate`, `DateOfBirth`, `Bonus`) and never drop your data. Assignment 4 adds two new tables, `Students` and `Courses`, in the same database. Assignments 5 and 6 go back to `Employees`. Assignment 7 creates its own database, `InstituteDB`, so a non-root MySQL user needs a `GRANT` for it first (see its README).

> 💡 The setup script uses `DROP TABLE IF EXISTS`, so you can re-run it any time for a fresh start.

## 🧠 Skills Practised

- Creating databases and tables, and inserting sample data
- Filtering rows with `WHERE`
- Combining conditions with `AND`, `OR` and `NOT`
- Matching lists and patterns with `IN`, `NOT IN` and `LIKE`
- Working with ranges using `BETWEEN`
- Making output readable with column aliases (`AS`)
- Sorting and limiting results with `ORDER BY` and `LIMIT`
- Summarising data with `SUM`, `MIN`, `MAX`, `COUNT` and `GROUP BY`
- Creating databases and tables and changing data with `INSERT`, `UPDATE` and `DELETE`
- Using window functions (`OVER`, `PARTITION BY`, `RANK`) and saving queries as views with `CREATE VIEW`
- Labelling data with `CASE` and writing readable queries with CTEs (`WITH`)
- Combining tables with `INNER JOIN`, `LEFT JOIN` and `RIGHT JOIN`, and finding unmatched rows with `IS NULL`
- Working with dates using `YEAR`, `MONTH`, `CURDATE` and `DATEDIFF`, and handling `NULL` values
- Cleaning and reshaping text with `UPPER`, `LOWER`, `LENGTH`, `CONCAT`, `REPLACE` and `TRIM`

## 🛠️ Tech Used

| Tool | Purpose |
|---|---|
| **MySQL 8.0** | Database engine |
| **MySQL Workbench** | Writing and running queries |
| **Git & GitHub** | Version control and hosting |

## 👨‍💻 Author

**Mohak Mittal**
🔗 [GitHub](https://github.com/Mohak-Mittal) · [LinkedIn](https://linkedin.com/in/mohak-mittal92)

---

<div align="center">

⭐ If this helped you, drop a star on the repo!

</div>
