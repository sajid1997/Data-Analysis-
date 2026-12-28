# SQL Data Analysis Practice

This repository contains SQL Server queries for employee and department reporting scenarios using the `Mulazim` practice table.

## Analysis Topics

- Department hiring trends over the last 12 months
- Workforce status counts and inactive percentage
- Employee email-domain breakdown
- Salary compared with department average
- Employees whose salary is above the department average while age is below it

## Files

| SQL file | Purpose |
|---|---|
| [Department Hiring Trend.sql](./Department%20Hiring%20Trend.sql) | Counts recent hires by department |
| [Department Workforce Health .sql](./Department%20Workforce%20Health%20.sql) | Summarizes total, active, and inactive employees |
| [Email Domain Breakdown.sql](./Email%20Domain%20Breakdown.sql) | Extracts email domains and counts employees |
| [Salary vs Department Average Flag.sql](./Salary%20vs%20Department%20Average%20Flag.sql) | Compares employee salary with department average |
| [Salary and Age vs Department Averages.sql](./Salary%20%3E%20department%20average%20salary%20Age%20%3C%20department%20average%20age.sql) | Filters employees by salary and age compared with department averages |

## SQL Concepts

- SELECT and filtering
- GROUP BY and HAVING
- Aggregate functions
- CASE expressions
- Date functions
- Common Table Expressions (CTEs)
- String functions

## Requirements

The scripts are written for SQL Server / T-SQL and expect a table named `Mulazim` with the columns referenced in each query. Use a matching practice database and schema before running them.

**Author:** Sajid Karim
