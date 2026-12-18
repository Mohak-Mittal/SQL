# CompanyDB SQL Assignment

This folder contains the complete MySQL solution for all 20 questions.

## Folder structure
- `00_Setup/` — creates `CompanyDB`, creates `Employees`, and inserts 35 sample records.
- `01_Section_A_SELECT_FROM_WHERE/` — Q1–Q5.
- `02_Section_B_AND_OR_NOT/` — Q6–Q10.
- `03_Section_C_IN_NOT_IN/` — Q11–Q13.
- `04_Section_D_LIKE/` — Q14–Q16.
- `05_Section_E_BETWEEN_AS/` — Q17–Q20.
- `all_queries.txt` — all setup statements and questions in one readable text file.
- `run_all.sql` — complete executable SQL script.

## How to run in MySQL Workbench
1. Open `00_Setup/00_create_database_table_insert_data.sql` and execute it first.
2. Open and execute the question files in the section folders. You can execute each file separately.
3. Alternatively, open `run_all.sql` and execute the full script from top to bottom.
4. Confirm the setup by checking that `Total_Employees` is 35.

## Notes
- The scripts use MySQL syntax.
- `BETWEEN` includes both endpoints.
- `LIKE` follows the database collation's case-sensitivity rules; default MySQL collations are commonly case-insensitive.
- The setup script drops and recreates the `Employees` table each time it runs. Do not rerun it if you need to preserve changes made to that table.
