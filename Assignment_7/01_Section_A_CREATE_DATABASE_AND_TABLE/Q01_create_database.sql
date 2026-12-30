-- Q1. Create a database named InstituteDB and select it using the appropriate SQL command.
CREATE DATABASE IF NOT EXISTS InstituteDB;
USE InstituteDB;

-- Verify: the selected database
SELECT DATABASE() AS Current_Database;
