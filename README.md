# SQL Claims & Payment Support Project

## Project Overview

This project is a SQL-based Claims and Payment Support Lab created to practice SQL queries and investigate common data-related issues in a healthcare claims and payment database.

The project focuses on retrieving, filtering, analyzing and troubleshooting data across relational tables using MySQL.

## Database

Database Name: `claims_payment`

### Tables

**1. customers**
- customer_id
- customer_name
- email
- phone

**2. claims**
- claim_id
- customer_id
- claim_date
- claim_amount
- claim_status

**3. payments**
- payment_id
- claim_id
- payment_date
- payment_amount
- payment_status

## Tools Used

- MySQL
- Linux (Ubuntu)
- Git
- GitHub

## SQL Skills Practiced

- SELECT queries
- WHERE conditions
- AND / OR
- IN / NOT IN
- BETWEEN
- LIKE
- ORDER BY
- LIMIT
- NULL handling
- INNER JOIN
- LEFT JOIN
- Multi-table JOINs
- COUNT and SUM
- GROUP BY and HAVING
- Subqueries
- CASE statements
- UPDATE and DELETE
- Transactions
- COMMIT and ROLLBACK

## Support Scenarios Investigated

- Identifying claims without payment records
- Investigating payment amount mismatches
- Identifying claims with failed payments
- Identifying missing customer references
- Finding duplicate payment records
- Checking invalid or unexpected payment values
- Identifying NULL values
- Investigating claim and payment status inconsistencies

## Project Structure

- 01_basic_queries.sql
- 02_filtering_queries.sql
- 03_joins.sql
- 04_aggregations.sql
- 05_subqueries.sql
- 06_troubleshooting.sql
- 07_data_modification.sql
- README.md

## Project Objective

The objective of this project is to develop practical SQL skills for entry-level Application Support and Production Support roles by working with relational data, performing investigations and understanding common data issues.
