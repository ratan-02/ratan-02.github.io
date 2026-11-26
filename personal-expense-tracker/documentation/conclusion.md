# Conclusion & Academic Viva Guide

## 1. Project Summary
The **Personal Expense Tracker and Budget Dashboard** successfully demonstrates how core computing tools—Python, Oracle SQL/PL/SQL, and Power BI—integrate into a coherent, practical data analytics application. The project addresses a genuine problem faced by college students while strictly maintaining syllabus integrity without introducing un-taught web frameworks or machine learning black-boxes.

## 2. Key Achievements
- **Python Backend**: Implemented clean modular functions using fundamental control flow, data structures (lists and dictionaries), and robust CSV file handling.
- **Relational Integrity (Oracle SQL)**: Designed normalized tables with `PRIMARY KEY`, `NOT NULL`, and `CHECK` constraints ensuring domain integrity.
- **Automated Business Rules (PL/SQL)**: Authored a stored procedure using cursors/aggregations, variables, and conditional blocks to enforce monthly budget limits.
- **Business Intelligence (Power BI)**: Crafted an executive dashboard inspired by the DropX Admin design system with custom DAX calculations, responsive filters, and KPI cards.
- **Cross-Platform Consistency**: Verified that all 15 transactions total exactly **Rs. 6,119.00** across Python terminal reports, Oracle SQL query results, and Power BI visuals.

---

## 3. Academic Viva & Defense Questions

### Q1: Why did you use CSV instead of an embedded database like SQLite or MongoDB?
**Answer:**
> CSV (Comma-Separated Values) represents standard tabular file storage directly covered under the B.Tech file handling syllabus (`csv` module). It is human-readable, lightweight, and universally supported by both Oracle SQL Developer (for import/export) and Power BI Desktop (as a native data source), avoiding unnecessary external libraries.

### Q2: How does the system handle an invalid expense amount?
**Answer:**
> In Python, a `while True` loop with a `try-except ValueError` block intercepts non-numerical entries and ensures amounts are strictly positive (`amount > 0`). In Oracle SQL, a table-level constraint `CHECK (amount > 0)` guarantees that negative or zero amounts cannot be inserted at the database level.

### Q3: What is the purpose of the PL/SQL stored procedure?
**Answer:**
> The `CHECK_MONTHLY_BUDGET` procedure encapsulates the business logic on the database tier. It takes a target month and year as input parameters, computes the sum of expenditures using `NVL(SUM(amount), 0)`, compares it with the allocated threshold from the `BUDGET` table, and outputs whether the student is within budget or overspent.

### Q4: Explain the primary DAX measures used in the Power BI dashboard.
**Answer:**
> We created explicit DAX measures:
> - `Total_Expense = SUM(sample_expenses[amount])`
> - `Remaining_Budget = [Monthly_Budget] - [Total_Expense]`
> - `Budget_Utilization = DIVIDE([Total_Expense], [Monthly_Budget], 0)`
> These allow the visual cards and charts to update dynamically whenever slicers (category or date range) are manipulated.

---

## 4. Future Enhancements (Post-Syllabus Scope)
1. **SMS / UPI Automated Parsing**: Incorporating natural language processing or regex to extract expense details directly from bank transaction SMS messages.
2. **Predictive Spending Forecast**: Implementing time-series linear regression to forecast end-of-month expenditure based on current daily burn rate.
3. **Multi-User Authentication**: Supporting multiple student profiles with role-based access control and password hashing.
