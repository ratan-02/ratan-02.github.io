-- ====================================================================
-- Academic Project: Personal Expense Tracker and Budget Dashboard
-- ABES Engineering College - 2nd Year B.Tech (DBMS Practical)
-- Script 1: Database Table Creation (DDL)
-- ====================================================================

-- Drop existing tables if re-running
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE EXPENSES CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE BUDGET CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

-- 1. Create BUDGET Table
-- Stores monthly budget allocations
CREATE TABLE BUDGET (
    budget_id NUMBER PRIMARY KEY,
    budget_month NUMBER(2) NOT NULL CHECK (budget_month BETWEEN 1 AND 12),
    budget_year NUMBER(4) NOT NULL CHECK (budget_year >= 2000),
    budget_amount NUMBER(10, 2) NOT NULL CHECK (budget_amount > 0),
    CONSTRAINT uq_month_year UNIQUE (budget_month, budget_year)
);

-- 2. Create EXPENSES Table
-- Stores all individual personal expense entries
CREATE TABLE EXPENSES (
    expense_id NUMBER PRIMARY KEY,
    expense_date DATE NOT NULL,
    amount NUMBER(10, 2) NOT NULL CHECK (amount > 0),
    category VARCHAR2(50) NOT NULL CHECK (
        category IN ('Food', 'Travel', 'Shopping', 'Education', 'Entertainment', 'Bills', 'Healthcare', 'Other')
    ),
    description VARCHAR2(255),
    payment_method VARCHAR2(30) CHECK (
        payment_method IN ('Cash', 'UPI', 'Debit Card', 'Credit Card', 'Net Banking')
    )
);

-- Comments on tables and columns for academic clarity
COMMENT ON TABLE BUDGET IS 'Monthly spending limits set by user';
COMMENT ON TABLE EXPENSES IS 'Detailed individual transaction records';

COMMIT;
