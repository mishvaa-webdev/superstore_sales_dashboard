# Superstore Sales & Data Analytics Portfolio

A practical data analytics portfolio built with the Superstore sales dataset. This repository includes an interactive Microsoft Excel dashboard and a SQLite project demonstrating relational database design and SQL analysis.

## Projects

### 1. Excel Sales & Profit Dashboard
An interactive dashboard for exploring sales, profit, category performance, regional results, and monthly trends.

**Tools:** Microsoft Excel, PivotTables, PivotCharts, slicers, and formulas.

Files:
- [Excel dashboard workbook](Excel-Assignment/Superstore_Sales_dashboard.xlsx)
- [Dashboard preview](Excel-Assignment/SUPERSTORE_DASHBOARD.png)

### 2. SQL Joins, GROUP BY & Subqueries
A SQLite database split into Customers, Products, and Orders tables, with primary and foreign key relationships. The SQL scripts include 14 analysis and data-quality queries covering INNER JOIN, LEFT JOIN (including a no-order test customer), GROUP BY, HAVING, ISO date-based monthly revenue, product-name consistency checks, subqueries, CASE, and combined filters.

**Tools:** SQL, SQLite, DB Browser for SQLite.

Files:
- [Database schema and table setup](SQL-Assignment/SQL_Schema.sql)
- [SQL analysis queries](SQL-Assignment/SQL_Joins_Subqueries.sql)
- [SQLite database](SQL-Assignment/Superstore_Sales.db)
- [SQL assignment folder](SQL-Assignment/)
- [Query result screenshots](SQL-Assignment/Screenshots/)

**Run order:** First run SQL_Schema.sql against the original sales table, then run SQL_Joins_Subqueries.sql. The schema rebuilds the relational tables, normalises dates to YYYY-MM-DD, and inserts a test customer with no orders. Re-capture screenshots after executing the revised scripts so the evidence matches the updated queries.

## Dataset
Superstore sales dataset containing 9,994 order-line records. The SQL schema derives customer and product dimension tables and an orders fact table from the source sales table.

## Repository Structure

    superstore_sales_dashboard/
    ├── README.md
    ├── Excel-Assignment/
    │   ├── Superstore_Sales_dashboard.xlsx
    │   └── SUPERSTORE_DASHBOARD.png
    └── SQL-Assignment/
        ├── SQL_Schema.sql
        ├── SQL_Joins_Subqueries.sql
        ├── Superstore_Sales.db
        └── Screenshots/

## Purpose
To demonstrate practical skills in spreadsheet-based analysis, dashboard development, relational database design, SQL querying, and communicating business insights.
