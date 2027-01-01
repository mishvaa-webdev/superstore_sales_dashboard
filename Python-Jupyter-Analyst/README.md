# Python and Jupyter for Data Analysts

**Internship task:** Python and Jupyter for Analysts  
**Project:** CSV inspection and basic analysis using core Python (without Pandas)

## Notebook

Open [`Python_for_Analysts.ipynb`](./Python_for_Analysts.ipynb) to view the complete practical notebook.

## Topics covered

1. Variables and basic data types
2. Lists and dictionaries
3. `for` loops
4. Reusable functions
5. Creating and reading CSV files with Python's built-in `csv` module
6. Returning CSV row count, column names, and numeric column totals
7. Optional analysis of the Superstore dataset

## Requirements

- Python 3
- Jupyter Notebook / JupyterLab
- No Pandas is used in this task

## Run locally in VS Code

1. Open this folder in VS Code.
2. Open `Python_for_Analysts.ipynb`.
3. Select the installed Python 3 kernel.
4. Run the notebook cells from top to bottom.

The notebook creates a small demonstration CSV automatically, so it can run without an external dataset. To analyse the Superstore data, place `Superstore_cleaned.csv` in the same folder as the notebook; the final analysis cell will use it automatically when found.

## Main function

`analyze_csv(file_path)` returns a dictionary containing:

- `row_count`: number of data rows, excluding the header
- `column_names`: CSV header names
- `totals`: totals for numeric columns

The function uses Python's built-in `csv` module and does not use Pandas.

## Submission

[Open the Jupyter Notebook on GitHub](https://github.com/mishvaa-webdev/superstore_sales_dashboard/blob/main/Python-Jupyter-Analyst/Python_for_Analysts.ipynb)
