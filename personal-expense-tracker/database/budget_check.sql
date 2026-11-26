-- ====================================================================
-- Academic Project: Personal Expense Tracker and Budget Dashboard
-- Script 3: PL/SQL Monthly Budget Checker
-- Implements: Procedure, Variables, Aggregate SELECT INTO, IF-THEN-ELSE
-- ====================================================================

SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE CHECK_MONTHLY_BUDGET (
    p_month IN NUMBER,
    p_year  IN NUMBER
)
IS
    v_budget_amount  NUMBER(10, 2) := 0;
    v_total_expenses NUMBER(10, 2) := 0;
    v_remaining      NUMBER(10, 2) := 0;
    v_pct_used       NUMBER(5, 2)  := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('==================================================');
    DBMS_OUTPUT.PUT_LINE('   MONTHLY BUDGET & EXPENDITURE STATUS AUDIT      ');
    DBMS_OUTPUT.PUT_LINE('==================================================');
    DBMS_OUTPUT.PUT_LINE('Checking Period: Month ' || p_month || ' / Year ' || p_year);

    -- 1. Fetch allocated budget for the given month & year
    BEGIN
        SELECT budget_amount 
        INTO v_budget_amount
        FROM BUDGET
        WHERE budget_month = p_month AND budget_year = p_year;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('WARNING: No budget record found for Month: ' || p_month || ', Year: ' || p_year);
            RETURN;
    END;

    -- 2. Calculate sum of expenses incurred in that month & year
    SELECT NVL(SUM(amount), 0)
    INTO v_total_expenses
    FROM EXPENSES
    WHERE EXTRACT(MONTH FROM expense_date) = p_month
      AND EXTRACT(YEAR FROM expense_date)  = p_year;

    -- 3. Calculate status and budget metrics
    v_remaining := v_budget_amount - v_total_expenses;
    IF v_budget_amount > 0 THEN
        v_pct_used := ROUND((v_total_expenses / v_budget_amount) * 100, 2);
    END IF;

    -- 4. Display results with condition checks
    DBMS_OUTPUT.PUT_LINE('Allocated Budget : Rs. ' || TO_CHAR(v_budget_amount, '999,999.99'));
    DBMS_OUTPUT.PUT_LINE('Total Spending   : Rs. ' || TO_CHAR(v_total_expenses, '999,999.99'));
    DBMS_OUTPUT.PUT_LINE('Budget Utilized  : ' || v_pct_used || '%');

    IF v_total_expenses > v_budget_amount THEN
        DBMS_OUTPUT.PUT_LINE('STATUS           : [ALERT] BUDGET EXCEEDED!');
        DBMS_OUTPUT.PUT_LINE('Overspent Amount : Rs. ' || TO_CHAR(v_total_expenses - v_budget_amount, '999,999.99'));
    ELSIF v_total_expenses = v_budget_amount THEN
        DBMS_OUTPUT.PUT_LINE('STATUS           : [WARNING] EXACT BUDGET LIMIT REACHED (100%)');
    ELSE
        DBMS_OUTPUT.PUT_LINE('STATUS           : [OK] WITHIN BUDGET');
        DBMS_OUTPUT.PUT_LINE('Remaining Budget : Rs. ' || TO_CHAR(v_remaining, '999,999.99'));
    END IF;
    DBMS_OUTPUT.PUT_LINE('==================================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error executing budget audit: ' || SQLERRM);
END;
/

-- Sample Anonymous PL/SQL Block to demonstrate execution:
BEGIN
    CHECK_MONTHLY_BUDGET(11, 2026);
END;
/
