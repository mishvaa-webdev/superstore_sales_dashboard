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
A SQLite database split into Customers, Products, and Orders tables, with primary and foreign key relationships. The SQL assignment contains 12 analytical queries covering:

- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Monthly revenue and profit
- Top five customers by profit
- Above-average product sales
- CASE-based profit/loss classification
- Products with negative total profit

**Tools:** SQL, SQLite, DB Browser for SQLite.

Files:
- [Database schema and table setup](SQL-Assignment/SQL_Schema.sql)
- [12 SQL analysis queries](SQL-Assignment/SQL_Joins_Subqueries.sql)
- [SQLite database](SQL-Assignment/Superstore_Sales.db)
- [SQL assignment ZIP](SQL-Assignment/SQL_Assignment.zip)
- [Query result screenshots](SQL-Assignment/Screenshots/)

## Dataset
Superstore sales dataset containing 9,994 order-line records. The SQL schema derives customer and product dimension tables and an orders fact table from the source sales table.

## Repository Structure

```text
superstore_sales_dashboard/
├── README.md
├── Excel-Assignment/
│   ├── Superstore_Sales_dashboard.xlsx
│   └── SUPERSTORE_DASHBOARD.png
└── SQL-Assignment/
    ├── SQL_Schema.sql
    ├── SQL_Joins_Subqueries.sql
    ├── Superstore_Sales.db
    ├── SQL_Assignment.zip
    └── Screenshots/
        ├── 01_Table_Verification.png
        └── 02–13_query_result_screenshots.png
```

## Purpose
To demonstrate practical skills in spreadsheet-based analysis, dashboard development, relational database design, SQL querying, and communicating business insights.