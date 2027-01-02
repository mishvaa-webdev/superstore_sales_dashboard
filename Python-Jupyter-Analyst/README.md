# Python and Jupyter for Data Analysts

**Internship task:** Python and Jupyter for Analysts  
**Project:** Real Superstore CSV analysis using core Python (without Pandas)

## Notebook

Open [Python_for_Analysts.ipynb](./Python_for_Analysts.ipynb) to view the practical notebook.

## Topics covered

1. Variables and basic data types
2. Lists and dictionaries
3. `for` loops
4. Reusable functions
5. Reading CSV files with Python's built-in `csv` module
6. Returning actual row count, column names, and numeric column totals
7. Grouping product sales and displaying the top 5 products by total sales
8. Adding short business notes to explain the results

## Requirements

- Python 3
- Jupyter Notebook / JupyterLab
- Real Superstore CSV file named `Superstore_cleaned.csv`
- Pandas is not used in this task

## Run locally in VS Code

1. Open this folder in VS Code.
2. Place `Superstore_cleaned.csv` in the same folder as the notebook.
3. Open `Python_for_Analysts.ipynb`.
4. Select the installed Python 3 kernel.
5. Run all cells from top to bottom.

The notebook deliberately stops with a clear error if the real dataset is missing. It does not silently substitute a small sample file, so the displayed analysis is based on the actual Superstore CSV.

## Main function

`analyze_csv(file_path)` returns a dictionary containing:

- `row_count`: number of data rows, excluding the header
- `column_names`: CSV header names
- `totals`: totals for numeric columns
- `rows`: records used for the top-product calculation

The notebook calculates Sales, Profit, and Quantity totals and ranks the top five products by combined Sales. The business notes explain what each result means and clarify that high sales do not automatically mean high profit.

## Submission

[Open the Jupyter Notebook on GitHub](https://github.com/mishvaa-webdev/superstore_sales_dashboard/blob/main/Python-Jupyter-Analyst/Python_for_Analysts.ipynb)
