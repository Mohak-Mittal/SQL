-- ==========================================================
-- Optional reset: wipes InstituteDB so you can start the assignment again.
-- Only InstituteDB is dropped. CompanyDB and its tables are never touched.
-- run_all.sql runs this first, so every run starts from the same clean state.
-- ==========================================================
DROP DATABASE IF EXISTS InstituteDB;
