-- ====================================================================
-- Academic Project: Personal Expense Tracker and Budget Dashboard
-- Script 2: Sample Data Population (DML)
-- Matches sample_expenses.csv exactly for data reconciliation
-- ====================================================================

-- 1. Populate BUDGET Table
INSERT INTO BUDGET (budget_id, budget_month, budget_year, budget_amount)
VALUES (1, 11, 2026, 8000.00);

INSERT INTO BUDGET (budget_id, budget_month, budget_year, budget_amount)
VALUES (2, 10, 2026, 7500.00);

-- 2. Populate EXPENSES Table (November 2026 transactions)
INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (1, TO_DATE('2026-11-01', 'YYYY-MM-DD'), 250.00, 'Food', 'College Canteen Lunch', 'UPI');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (2, TO_DATE('2026-11-02', 'YYYY-MM-DD'), 120.00, 'Travel', 'Auto rickshaw to college', 'Cash');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (3, TO_DATE('2026-11-03', 'YYYY-MM-DD'), 850.00, 'Education', 'Data Structures Reference Book', 'Debit Card');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (4, TO_DATE('2026-11-05', 'YYYY-MM-DD'), 499.00, 'Bills', 'Mobile Recharge 1.5GB/day', 'UPI');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (5, TO_DATE('2026-11-06', 'YYYY-MM-DD'), 300.00, 'Food', 'Evening snacks and coffee', 'Cash');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (6, TO_DATE('2026-11-08', 'YYYY-MM-DD'), 1200.00, 'Shopping', 'Winter college hoodie', 'UPI');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (7, TO_DATE('2026-11-10', 'YYYY-MM-DD'), 350.00, 'Entertainment', 'Movie ticket weekend show', 'Debit Card');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (8, TO_DATE('2026-11-12', 'YYYY-MM-DD'), 180.00, 'Healthcare', 'Cough syrup and paracetamol', 'UPI');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (9, TO_DATE('2026-11-14', 'YYYY-MM-DD'), 140.00, 'Travel', 'Metro card recharge', 'UPI');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (10, TO_DATE('2026-11-16', 'YYYY-MM-DD'), 420.00, 'Food', 'Domino''s pizza treat with friends', 'Debit Card');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (11, TO_DATE('2026-11-18', 'YYYY-MM-DD'), 600.00, 'Education', 'DBMS Lab manual and spiral binding', 'Cash');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (12, TO_DATE('2026-11-20', 'YYYY-MM-DD'), 250.00, 'Other', 'Hostel laundry service', 'UPI');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (13, TO_DATE('2026-11-22', 'YYYY-MM-DD'), 310.00, 'Food', 'Dinner at Dhaba', 'UPI');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (14, TO_DATE('2026-11-24', 'YYYY-MM-DD'), 150.00, 'Travel', 'Shared cab fare', 'Cash');

INSERT INTO EXPENSES (expense_id, expense_date, amount, category, description, payment_method)
VALUES (15, TO_DATE('2026-11-25', 'YYYY-MM-DD'), 500.00, 'Shopping', 'Bluetooth earphones case', 'UPI');

COMMIT;

-- Verification Queries (SQL Aggregate Queries taught in 2nd year):

-- Query 1: Total and Average Expenditure
SELECT 
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_expenditure,
    ROUND(AVG(amount), 2) AS average_expense,
    MAX(amount) AS highest_single_expense,
    MIN(amount) AS lowest_single_expense
FROM EXPENSES;

-- Query 2: Category-wise spending with percentage contribution
SELECT 
    category,
    COUNT(*) AS transaction_count,
    SUM(amount) AS category_total,
    ROUND(AVG(amount), 2) AS category_avg
FROM EXPENSES
GROUP BY category
ORDER BY category_total DESC;

-- Query 3: Payment method breakdown
SELECT 
    payment_method,
    COUNT(*) AS count_payments,
    SUM(amount) AS total_paid
FROM EXPENSES
GROUP BY payment_method
ORDER BY total_paid DESC;
