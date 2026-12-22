<div align="center">

# 🗄️ SQL Assignments

### My SQL learning journey, one assignment at a time

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge)
![Assignments](https://img.shields.io/badge/Assignments-1-success?style=for-the-badge)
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
| 2 | Assignment_2 | Coming soon | – | ⏳ Upcoming |

## 🗂️ Repository Structure

```text
SQL/
└── Assignment_1/
    ├── 00_Setup/                    # Creates CompanyDB, Employees table, 35 records
    ├── 01_Section_A_SELECT_FROM_WHERE/
    ├── 02_Section_B_AND_OR_NOT/
    ├── 03_Section_C_IN_NOT_IN/
    ├── 04_Section_D_LIKE/
    ├── 05_Section_E_BETWEEN_AS/
    ├── Photo/                       # Output screenshots
    ├── all_queries.txt              # All 20 queries in one file
    ├── run_all.sql                  # Run everything in one go
    └── README.md                    # Details of Assignment 1
```

## 🚀 How to Run

**Requirements:** MySQL 8.0+ and MySQL Workbench (or any MySQL client).

```bash
# 1. Clone the repo
git clone https://github.com/Mohak-Mittal/SQL.git
cd SQL/Assignment_1
```

1. Open MySQL Workbench and connect to your local server.
2. Open `run_all.sql` to set up the database and run every query, **or** open the files in `00_Setup` first and then the section folders one by one.
3. Check the results against the screenshots in the `Photo` folder.

> 💡 The setup script uses `DROP TABLE IF EXISTS`, so you can re-run it any time for a fresh start.

## 🧠 Skills Practised

- Creating databases and tables, and inserting sample data
- Filtering rows with `WHERE`
- Combining conditions with `AND`, `OR` and `NOT`
- Matching lists and patterns with `IN`, `NOT IN` and `LIKE`
- Working with ranges using `BETWEEN`
- Making output readable with column aliases (`AS`)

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
