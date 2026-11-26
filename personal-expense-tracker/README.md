# Personal Expense Tracker and Budget Dashboard
### Academic Project | 2nd Year B.Tech (ABES Engineering College)

An end-to-end personal finance analytics system designed for college students to track expenses, monitor monthly budget limits, and gain clear financial insights through an executive Power BI dashboard.

---

## 1. Syllabus Topics Used vs. Excluded

### Syllabus Topics Included:
- **Python**: Variables, Datatypes, Functions, Loops (`for`, `while`), Lists, Dictionaries, File I/O (`csv` module), `datetime` validation.
- **Oracle SQL**: DDL (`CREATE TABLE`, constraints `PRIMARY KEY`, `CHECK`), DML (`INSERT`, `SELECT`, `UPDATE`, `DELETE`), Aggregates (`SUM`, `AVG`, `COUNT`, `MIN`, `MAX`), `GROUP BY`, `ORDER BY`.
- **PL/SQL**: Stored Procedure, Variable Declaration, Aggregate Queries (`SELECT INTO`), Conditional Logic (`IF-THEN-ELSIF`), `DBMS_OUTPUT`.
- **Power BI**: Data import from CSV, Data modeling, DAX measures (`SUM`, `DIVIDE`, `AVERAGE`, `COUNTROWS`), DropX Admin visual UI design (KPI cards, Donut chart, Line trend, Slicers).

### Topics Intentionally Excluded (Per Strict Instructions):
- No web frameworks (Streamlit, Flask, Django, React, Node.js).
- No non-relational or un-taught databases (MongoDB, SQLite, Firebase).
- No heavy or un-taught Python packages (Pandas, NumPy, Matplotlib, Scikit-learn).
- No complex ORMs or advanced web scraping.

---

## 2. Project Directory Structure

```
personal-expense-tracker/
│
├── python/
│   ├── main.py                     # Interactive Python CLI expense manager
│   └── sample_expenses.csv         # Baseline CSV dataset (15 records)
│
├── database/
│   ├── create_tables.sql           # Oracle DDL for BUDGET and EXPENSES tables
│   ├── insert_data.sql             # Oracle DML and analytical SQL queries
│   └── budget_check.sql            # PL/SQL procedure for monthly budget audit
│
├── powerbi/
│   ├── dashboard_setup_guide.md    # Step-by-step DropX layout instructions
│   └── dax_measures.txt            # Ready-to-use DAX formula library
│
├── documentation/
│   ├── problem_statement.md        # Background, problem statement, objectives
│   ├── project_workflow.md         # 3-tier architecture & dataflow diagrams
│   ├── test_cases.md               # Quality test matrix & validation results
│   └── conclusion.md               # Summary, future scope & Viva Q&A
│
└── README.md                       # Master project overview & execution guide
```

---

## 3. How to Run the Project

### Stage 1: Running the Python Prototype
1. Open PowerShell or Command Prompt.
2. Navigate to the `python` directory:
   ```powershell
   cd "C:\Users\kumar\OneDrive\Desktop\class\project\hcl\personal-expense-tracker\python"
   ```
3. Run the Python application:
   ```powershell
   python main.py
   ```
4. Use the menu options (1–7) to add expenses, inspect records, check budget alerts, and generate analytics.

### Stage 2: Running Oracle SQL & PL/SQL
1. Open **Oracle SQL Developer** or **SQL*Plus**.
2. Connect to your Oracle database schema.
3. Execute the scripts in sequence:
   - Run `@database/create_tables.sql` to build the tables.
   - Run `@database/insert_data.sql` to populate sample data and run analytical queries.
   - Run `@database/budget_check.sql` to compile and execute the PL/SQL stored procedure.

### Stage 3: Setting Up Power BI Dashboard
1. Open **Power BI Desktop**.
2. Follow the detailed steps in `powerbi/dashboard_setup_guide.md`.
3. Ingest `python/sample_expenses.csv`.
4. Copy and paste the formulas from `powerbi/dax_measures.txt` into New Measures.
5. Lay out the DropX Admin themed visuals (Indigo, Cyan, Green, and Orange KPI cards, Donut chart, Trend line).

---

## 4. Key Financial Baseline (November 2026)
- **Monthly Budget**: Rs. 8,000.00
- **Total Expenditure**: Rs. 6,119.00 (15 transactions)
- **Remaining Budget**: Rs. 1,881.00
- **Budget Utilization**: 76.5% (Within Budget)
- **Highest Spending Category**: Shopping (Rs. 1,700.00 across 2 items)
