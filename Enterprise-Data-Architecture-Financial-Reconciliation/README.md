
# Enterprise Data Architecture & Financial Reconciliation

## Project Overview

This project was developed as part of the **iStudio Data Analytics Internship**.

The objective is to build an end-to-end Python-based data processing and reconciliation pipeline that integrates data from multiple sources, performs data cleaning and validation, converts financial transactions from EUR to USD, and generates meaningful financial insights through a CFO dashboard.

The project simulates a real-world FinTech business scenario where financial transaction data is distributed across multiple systems and requires reconciliation before reporting.

## Problem Statement

A FinTech company needs a consolidated financial audit report for its CFO. However, the required information is spread across three different data sources:

- **Enterprise Database:** Contains user records with multiple historical status updates.
- **Server Logs:** Contains approximately 100,000 raw transaction log entries, including successful and failed transactions.
- **Exchange Rate Data:** Contains daily EUR-to-USD exchange rates, with missing values on certain dates.

The challenge is to extract reliable transaction data, identify currently active users, handle missing exchange rates, reconcile financial records and generate accurate financial summaries.

## Project Solution

An end-to-end data processing workflow was developed using Python, SQL and Pandas.

### 1. SQL Data Extraction
- Connected to the SQLite database using Python's `sqlite3` library.
- Used SQL Common Table Expressions (CTEs) and `ROW_NUMBER()` window functions.
- Identified the latest status record for each user using `updated_at`.
- Filtered users whose latest status was `Active`.

### 2. Server Log Processing
- Loaded raw server logs into a Pandas DataFrame.
- Filtered out unsuccessful transactions marked as `ERROR`.
- Used regular expressions (Regex) and vectorized string operations to extract transaction dates, user IDs, product IDs and EUR values.
- Converted extracted fields into appropriate data types.

### 3. Exchange Rate Processing
- Loaded daily EUR-to-USD exchange rates.
- Handled missing exchange rates using forward filling (`ffill()`).
- Merged transaction records with exchange rates based on transaction dates.

### 4. Data Reconciliation
- Joined transaction records with the active-user dataset.
- Identified matched and unmatched user records.
- Validated missing exchange rates and financial values.
- Calculated USD revenue using the applicable exchange rate.

### 5. Financial Analysis and Dashboard
- Aggregated USD revenue by month.
- Identified the top five customers based on total USD revenue.
- Created a CFO Financial Dashboard using Matplotlib.

## Technologies and Tools

| Technology | Purpose |
|---|---|
| Python | Data processing and pipeline development |
| SQL | Database querying and user-status extraction |
| SQLite | Relational database |
| Pandas | Data cleaning, transformation and reconciliation |
| Regex | Extracting structured information from raw logs |
| NumPy | Numerical data processing |
| Matplotlib | Financial dashboard visualisation |
| Seaborn | Data visualisation |
| Jupyter Notebook | Development and execution environment |

## Project Workflow

1. Extract user information from the SQLite database.
2. Identify the latest user status and filter active users.
3. Read and process raw server logs.
4. Extract transaction details using Regex.
5. Clean and prepare daily exchange rate data.
6. Handle missing exchange rates using forward filling.
7. Merge transaction, user and exchange rate datasets.
8. Calculate USD revenue and perform reconciliation.
9. Generate monthly revenue and top-five customer analysis.
10. Create and export the final CFO dashboard and reconciliation dataset.

## Key Results

The completed pipeline produced the following results:

- **14,183** active users identified from the database.
- **53,899** transactions retained in the final active-user reconciliation dataset.
- **0** missing USD revenue values in the final dataset.
- Monthly USD revenue analysis completed.
- Top five customers identified based on total USD revenue.
- CFO Financial Dashboard generated successfully.

## Repository Structure

| File | Description |
|---|---|
| `enterprise_reconciliation_with_markdown.ipynb` | Main documented notebook containing the complete workflow, explanations, code and outputs. |
| `enterprise_reconciliation.ipynb` | Alternative notebook version of the reconciliation implementation. |
| `project.ipynb` | Earlier working notebook. |
| `enterprise_database.db` | SQLite database containing historical user records. |
| `server_logs.txt` | Raw server transaction logs. |
| `daily_exchange_rates.csv` | Daily EUR-to-USD exchange rate dataset. |
| `final_financial_reconciliation.csv` | Exported final reconciled transaction dataset. |
| `CFO_Dashboard.png` | Generated financial dashboard showing monthly revenue and top customers. |
| `JhansiRani_Selvam_Enterprise_Data_Reconciliation_Project_Report__Presentation.pdf` | Project report and presentation. |
| `README.md` | Project documentation. |

## Dashboard Preview

![CFO Financial Dashboard](CFO_Dashboard.png)

The dashboard presents:
- Monthly USD revenue trends.
- Top five customers by total USD revenue.

## How to Run the Project

1. Clone or download this repository.
2. Install the required Python libraries:

   ```bash
   pip install pandas numpy matplotlib seaborn
   ```

3. Ensure the input files are in the same directory as the notebook:
   - `enterprise_database.db`
   - `server_logs.txt`
   - `daily_exchange_rates.csv`

4. Open `enterprise_reconciliation_with_markdown.ipynb` using Jupyter Notebook or JupyterLab.
5. Select **Kernel → Restart & Run All**.
6. Execute the notebook to reproduce the data processing workflow, reconciliation results and dashboard.

The notebook exports the final reconciliation CSV and CFO dashboard image into the working directory.

## Conclusion

This project demonstrates the application of SQL, Python and data analytics techniques to solve a practical financial data reconciliation problem.

It highlights the importance of data extraction, data quality checks, transformation, multi-source integration, financial calculations and visual reporting in building reliable data analytics solutions.

---

**Project:** Enterprise Data Architecture & Financial Reconciliation  
**Program:** iStudio Data Analytics Internship  
**Author:** Jhansi Rani Selvam
