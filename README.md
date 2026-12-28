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
| [Department-Workforce-Health.sql](./Department-Workforce-Health.sql) | Summarizes total, active, and inactive employees |
| [Email Domain Breakdown.sql](./Email%20Domain%20Breakdown.sql) | Extracts email domains and counts employees |
| [Salary vs Department Average Flag.sql](./Salary%20vs%20Department%20Average%20Flag.sql) | Compares employee salary with department average |
| [Salary-Above-Average-and-Age-Below-Average.sql](./Salary-Above-Average-and-Age-Below-Average.sql) | Filters employees by salary and age compared with department averages |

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
