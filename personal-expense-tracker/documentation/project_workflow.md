# Project Workflow & System Architecture

## 1. System Architecture

The project follows a clean 3-tier academic architecture:

```
+-----------------------------------------------------------+
|                   PRESENTATION LAYER                      |
|                                                           |
|  [Python Interactive CLI]       [Power BI DropX Dashboard]|
|  - Terminal Menu                - KPI Cards               |
|  - Form Input & Prompts         - Donut & Trend Charts    |
|  - Real-time Alert Messages     - Dynamic Slicers         |
+-----------------------------+-----------------------------+
                              |
+-----------------------------v-----------------------------+
|                    BUSINESS LOGIC LAYER                   |
|                                                           |
|  [Python Expense Engine]        [Oracle PL/SQL Engine]    |
|  - Date & Amount Validation     - Stored Procedure        |
|  - Dynamic ID Generation        - SUM & NVL aggregation   |
|  - Budget Threshold Alert       - Exception handling      |
+-----------------------------+-----------------------------+
                              |
+-----------------------------v-----------------------------+
|                      DATA STORAGE LAYER                   |
|                                                           |
|  [sample_expenses.csv]          [Oracle RDBMS Tables]     |
|  - Tabular flat storage         - EXPENSES Table (DDL/DML)|
|  - Universal export format      - BUDGET Table (DDL/DML)  |
+-----------------------------------------------------------+
```

## 2. Functional Workflow

### Step 1: Expense Recording (Python)
1. User starts `main.py` and selects Option 1.
2. System prompts for date (defaults to current date if blank).
3. System validates that amount is a positive number.
4. User selects category from numbered list.
5. Record is appended to `sample_expenses.csv`.
6. Monthly total is re-computed and compared with monthly budget threshold.

### Step 2: Data Reconciliation & Storage (Oracle SQL)
1. Data from CSV is mirrored into the `EXPENSES` table in Oracle database.
2. Schema constraints enforce integrity (`CHECK` constraints for categories, positive amounts, valid months).
3. Standard aggregate queries (`SUM`, `AVG`, `COUNT`, `GROUP BY`) compute official category and monthly breakdowns.

### Step 3: Automated Budget Audit (PL/SQL)
1. PL/SQL procedure `CHECK_MONTHLY_BUDGET(p_month, p_year)` is executed.
2. The procedure retrieves the target monthly budget from the `BUDGET` table.
3. The procedure calculates the sum of all expenses matching the month and year.
4. If `Total_Expenses > Budget_Amount`, an alert banner is printed via `DBMS_OUTPUT`.
5. If `Total_Expenses <= Budget_Amount`, the remaining surplus balance is displayed.

### Step 4: Executive Visual Analytics (Power BI)
1. Power BI Desktop ingests `sample_expenses.csv`.
2. DAX measures compute Total Spend, Budget Utilization, and Remaining Funds.
3. The DropX Admin themed layout presents KPI cards, donut distribution, trend lines, and interactive category filters.
