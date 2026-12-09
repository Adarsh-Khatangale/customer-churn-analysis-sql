# Customer Churn Analysis Using PostgreSQL

## Project Overview
This project focuses on analyzing customer churn using PostgreSQL. SQL queries are used to organize customer data, perform data cleaning, analyze customer behavior, and generate reports to understand customer retention and churn patterns.

## Objectives
- Analyze overall customer churn and retention.
- Identify churn patterns across different contract types.
- Segment customers based on their tenure.
- Analyze monthly charges for churned and retained customers.
- Create reusable SQL views for reporting.

## Technologies Used
- **Database:** PostgreSQL
- **Database Management Tool:** pgAdmin 4
- **Query Language:** SQL

## Project Structure

The repository contains three SQL files:

1. **Create Tables:** Creates the required database tables.
2. **Analysis Queries:** Contains SQL queries for data preparation, cleaning, and customer churn analysis.
3. **Final Reports and Views:** Creates reporting views and retrieves summarized results.

## SQL Analysis and Operations

The project uses SQL concepts such as:
- CREATE TABLE
- SELECT, WHERE and ORDER BY
- GROUP BY and aggregate functions
- CASE statements
- Filtering and data cleaning
- Subqueries and conditional aggregation
- CREATE OR REPLACE VIEW

## Reporting Views

Four reporting views are created:

| View Name | Purpose |
|---|---|
| vw_churn_summary | Overall customer churn and retention summary |
| vw_contract_churn | Contract-wise churn analysis |
| vw_customer_segments | Customer segmentation based on tenure |
| vw_charges_analysis | Monthly charges analysis based on churn status |

## How to Run the Project

1. Install PostgreSQL and pgAdmin 4.
2. Create a database in PostgreSQL.
3. Open the SQL files using pgAdmin Query Tool.
4. Execute the table creation script.
5. Execute the analysis and data preparation queries.
6. Execute the final reporting and views script.
7. Run the SELECT queries to view the analysis results.

## Project Outcome

The project provides SQL-based customer churn analysis through reusable reporting views. It demonstrates practical knowledge of PostgreSQL, data cleaning, aggregation, analytical queries, and database reporting.

## Author
Computer Science Engineering Student

**Skills Demonstrated:** PostgreSQL | SQL | Data Cleaning | Data Analysis | Database Management
