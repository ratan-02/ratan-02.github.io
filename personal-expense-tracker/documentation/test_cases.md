# Test Cases & Validation Matrix

This document provides academic test cases and validation results executed across Python, Oracle SQL, and Power BI layers.

| Test Case ID | Test Scenario | Input Data | Expected Output | Actual Output | Status |
|---|---|---|---|---|---|
| **TC-01** | Normal Expense Entry | Date: `2026-11-26`<br>Amount: `350.00`<br>Category: `Food`<br>Payment: `UPI` | Record added with sequential ID, CSV updated, budget status refreshed | Expense ID 16 created, saved to CSV, budget checked | **PASS** |
| **TC-02** | Zero or Negative Amount | Amount: `0` or `-50` | Input rejected with prompt: *"Amount must be greater than zero"* | Re-prompted user until positive number entered | **PASS** |
| **TC-03** | Invalid Non-Numeric Amount | Amount: `"abc"` or `"$100"` | Input rejected with prompt: *"Invalid input! Please enter a valid numerical amount"* | Caught via `ValueError`, re-prompted | **PASS** |
| **TC-04** | Missing or Blank Category | Category choice left empty | System falls back to default category `"Other"` | Category set to `"Other"` | **PASS** |
| **TC-05** | Month-End Date Boundary | Date: `2026-11-30`<br>Amount: `200.00` | Successfully attributed to Month `2026-11` calculations | Correctly grouped under November 2026 | **PASS** |
| **TC-06** | Budget Breach Detection | Adding expense of `Rs. 2500.00` when budget is `Rs. 8000` and spent is `Rs. 6119` | Warning triggered: *"ALERT: BUDGET EXCEEDED by Rs. 619.00"* | Warning displayed in Python and PL/SQL procedure | **PASS** |
| **TC-07** | Expense Deletion | Delete Expense ID `2` | Record removed from list and CSV; subsequent views omit ID 2 | Record removed successfully | **PASS** |
| **TC-08** | Data Consistency Across Tools | Compare Total Spend across Python, Oracle SQL, and Power BI | All three environments report exactly `Rs. 6,119.00` for the 15 baseline records | Exact match across Python, SQL, and Power BI | **PASS** |
