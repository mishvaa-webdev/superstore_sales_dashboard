# Superstore Sales & Data Analytics Portfolio

A practical data analytics portfolio built with the Superstore sales dataset. This repository includes an Excel dashboard and two separate SQL assignments.

## Projects

### 1. Excel Sales & Profit Dashboard
An interactive dashboard for exploring sales, profit, category performance, regional results, and monthly trends.

**Tools:** Microsoft Excel, PivotTables, PivotCharts, slicers, and formulas.

- [Excel dashboard workbook](Excel-Assignment/Superstore_Sales_dashboard.xlsx)
- [Dashboard preview](Excel-Assignment/SUPERSTORE_DASHBOARD.png)

### 2. Basic SQL Assignment — 15 Queries
The earlier SQL task covering SELECT, WHERE, ORDER BY, LIMIT, DISTINCT, LIKE, BETWEEN, and IN.

- [Basic SQL assignment folder](SQL-Assignment/Basic-SQL/)

The original ZIP, SQL file, and 15 screenshots are to be added to this folder separately.

### 3. SQL Joins & Relational Database Assignment
The later SQL task uses Customers, Products, and Orders tables with primary/foreign-key relationships. The scripts cover INNER JOIN, LEFT JOIN (including a no-order test customer), GROUP BY, HAVING, subqueries, CASE, and data-quality checks.

**Tools:** SQL, SQLite, DB Browser for SQLite.

- [SQL JOIN assignment folder](SQL-Assignment/SQL-Joins/)
- [Schema and table setup](SQL-Assignment/SQL-Joins/SQL_Schema.sql)
- [SQL analysis queries](SQL-Assignment/SQL-Joins/SQL_Joins_Subqueries.sql)
- [SQLite database](SQL-Assignment/SQL-Joins/Superstore_Sales.db)
- [Query screenshots](SQL-Assignment/SQL-Joins/Screenshots/)

**Run order:** Confirm the original `sales` table exists, run `SQL_Schema.sql`, then run `SQL_Joins_Subqueries.sql`. The revised scripts still need to be executed and validated in DB Browser, and screenshots should then be refreshed to match the final results.

### 4. Python and Jupyter for Analysts
A beginner-friendly Jupyter Notebook covering variables, lists, dictionaries, loops, functions, and CSV reading with Python's built-in `csv` module. It calculates row counts, column names, and numeric totals without Pandas.

- [Open Python for Analysts notebook](Python-Jupyter-Analyst/Python_for_Analysts.ipynb)

## Dataset
Superstore sales dataset containing 9,994 order-line records.

## Repository Structure

    superstore_sales_dashboard/
    ├── README.md
    ├── Excel-Assignment/
    │   ├── Superstore_Sales_dashboard.xlsx
    │   └── SUPERSTORE_DASHBOARD.png
    └── SQL-Assignment/
        ├── Basic-SQL/
        │   └── README.md
        └── SQL-Joins/
            ├── README.md
            ├── SQL_Schema.sql
            ├── SQL_Joins_Subqueries.sql
            ├── Superstore_Sales.db
            └── Screenshots/

## Purpose
To demonstrate practical skills in spreadsheet-based analysis, dashboard development, relational database design, SQL querying, and communicating business insights.
