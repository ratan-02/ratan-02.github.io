"""
Personal Expense Tracker and Budget Dashboard
Academic Project - 2nd Year B.Tech (ABES Engineering College)
Curriculum Focus: Basic Python, Loops, Functions, Dictionaries, Lists, File I/O (CSV).
Strictly adheres to standard 2nd-year B.Tech syllabus without external frameworks.
"""

import csv
import os
from datetime import datetime

# Standard categories allowed in the system
CATEGORIES = [
    "Food",
    "Travel",
    "Shopping",
    "Education",
    "Entertainment",
    "Bills",
    "Healthcare",
    "Other"
]

# Standard payment methods
PAYMENT_METHODS = ["Cash", "UPI", "Debit Card", "Credit Card", "Net Banking"]

# CSV File Path
CSV_FILE = os.path.join(os.path.dirname(__file__), "sample_expenses.csv")

# Global budget storage (Simulating in-memory storage for active session)
# Default monthly budget (e.g., November 2026: Rs. 8000)
monthly_budgets = {
    "2026-11": 8000.0
}


def load_expenses():
    """Reads expense records from the CSV file into a list of dictionaries."""
    expenses = []
    if not os.path.exists(CSV_FILE):
        return expenses

    with open(CSV_FILE, mode='r', newline='', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            try:
                expenses.append({
                    "expense_id": int(row["expense_id"]),
                    "expense_date": row["expense_date"],
                    "amount": float(row["amount"]),
                    "category": row["category"] if row["category"] in CATEGORIES else "Other",
                    "description": row["description"],
                    "payment_method": row["payment_method"]
                })
            except (ValueError, KeyError):
                continue
    return expenses


def save_expenses(expenses):
    """Writes the list of expenses back to the CSV file."""
    fieldnames = ["expense_id", "expense_date", "amount", "category", "description", "payment_method"]
    with open(CSV_FILE, mode='w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for exp in expenses:
            writer.writerow(exp)


def generate_new_id(expenses):
    """Generates the next sequential integer ID."""
    if not expenses:
        return 1
    return max(exp["expense_id"] for exp in expenses) + 1


def add_expense():
    """Prompts the user to enter and validate a new expense."""
    print("\n--- ADD NEW EXPENSE ---")
    expenses = load_expenses()

    # 1. Date Input & Validation (YYYY-MM-DD)
    while True:
        date_str = input("Enter date (YYYY-MM-DD) [Leave blank for today]: ").strip()
        if not date_str:
            date_str = datetime.now().strftime("%Y-%m-%d")
            break
        try:
            datetime.strptime(date_str, "%Y-%m-%d")
            break
        except ValueError:
            print("Invalid date format! Please use YYYY-MM-DD (e.g., 2026-11-26).")

    # 2. Amount Input & Validation (Positive Float)
    while True:
        try:
            amount_input = float(input("Enter amount (Rs.): ").strip())
            if amount_input <= 0:
                print("Amount must be greater than zero.")
                continue
            amount = amount_input
            break
        except ValueError:
            print("Invalid input! Please enter a valid numerical amount.")

    # 3. Category Selection
    print("\nAvailable Categories:")
    for idx, cat in enumerate(CATEGORIES, start=1):
        print(f"  {idx}. {cat}")
    
    cat_choice = input(f"Select category (1-{len(CATEGORIES)}) [Default: Other]: ").strip()
    if cat_choice.isdigit() and 1 <= int(cat_choice) <= len(CATEGORIES):
        category = CATEGORIES[int(cat_choice) - 1]
    else:
        category = "Other"

    # 4. Description
    description = input("Enter description/notes: ").strip()
    if not description:
        description = "No description"

    # 5. Payment Method Selection
    print("\nPayment Methods:")
    for idx, pm in enumerate(PAYMENT_METHODS, start=1):
        print(f"  {idx}. {pm}")
    pm_choice = input(f"Select payment method (1-{len(PAYMENT_METHODS)}) [Default: Cash]: ").strip()
    if pm_choice.isdigit() and 1 <= int(pm_choice) <= len(PAYMENT_METHODS):
        payment_method = PAYMENT_METHODS[int(pm_choice) - 1]
    else:
        payment_method = "Cash"

    # Create new record
    new_id = generate_new_id(expenses)
    new_expense = {
        "expense_id": new_id,
        "expense_date": date_str,
        "amount": amount,
        "category": category,
        "description": description,
        "payment_method": payment_method
    }

    expenses.append(new_expense)
    save_expenses(expenses)
    print(f"\n Expense ID {new_id} added successfully!")

    # Check budget immediately for that month
    month_key = date_str[:7]
    check_budget_status(month_key, expenses)


def view_expenses():
    """Displays all recorded expenses in a clean tabular format."""
    expenses = load_expenses()
    if not expenses:
        print("\nNo expenses recorded yet.")
        return

    print("\n" + "=" * 95)
    print(f"{'ID':<4} | {'Date':<10} | {'Category':<14} | {'Amount (Rs.)':<12} | {'Payment':<12} | {'Description'}")
    print("-" * 95)
    for exp in sorted(expenses, key=lambda x: x["expense_id"]):
        print(f"{exp['expense_id']:<4} | {exp['expense_date']:<10} | {exp['category']:<14} | {exp['amount']:<12.2f} | {exp['payment_method']:<12} | {exp['description']}")
    print("=" * 95)
    print(f"Total Records: {len(expenses)}")


def delete_expense():
    """Removes an expense record by its ID."""
    print("\n--- DELETE AN EXPENSE ---")
    expenses = load_expenses()
    if not expenses:
        print("No expenses available to delete.")
        return

    try:
        target_id = int(input("Enter Expense ID to delete: ").strip())
    except ValueError:
        print("Invalid ID format! Must be an integer.")
        return

    found = False
    updated_expenses = []
    for exp in expenses:
        if exp["expense_id"] == target_id:
            found = True
        else:
            updated_expenses.append(exp)

    if found:
        save_expenses(updated_expenses)
        print(f" Expense ID {target_id} deleted successfully.")
    else:
        print(f" Expense ID {target_id} not found.")


def set_monthly_budget():
    """Sets the monthly spending budget."""
    print("\n--- SET MONTHLY BUDGET ---")
    month_input = input("Enter month (YYYY-MM, e.g., 2026-11): ").strip()
    if len(month_input) != 7 or month_input[4] != '-':
        print("Invalid format! Please use YYYY-MM.")
        return

    try:
        budget_amt = float(input("Enter monthly budget limit (Rs.): ").strip())
        if budget_amt <= 0:
            print("Budget must be greater than zero.")
            return
        monthly_budgets[month_input] = budget_amt
        print(f" Budget of Rs. {budget_amt:.2f} set for {month_input}.")
    except ValueError:
        print("Invalid amount!")


def check_budget_status(month_key=None, expenses=None):
    """Calculates total spend for a given month and alerts on breach."""
    if expenses is None:
        expenses = load_expenses()

    if not month_key:
        month_key = input("Enter month to check (YYYY-MM, e.g., 2026-11): ").strip()

    budget = monthly_budgets.get(month_key, 0.0)
    month_expenses = [exp for exp in expenses if exp["expense_date"].startswith(month_key)]
    total_spent = sum(exp["amount"] for exp in month_expenses)

    print(f"\n--- BUDGET SUMMARY FOR {month_key} ---")
    print(f"Budget Limit    : Rs. {budget:10.2f}")
    print(f"Total Spent     : Rs. {total_spent:10.2f}")
    
    if budget == 0:
        print("Note: No specific budget limit configured for this month.")
        return

    remaining = budget - total_spent
    if total_spent > budget:
        overspend = total_spent - budget
        print(f"ALERT: BUDGET EXCEEDED by Rs. {overspend:.2f}! ({(total_spent/budget)*100:.1f}% utilized)")
    else:
        pct_used = (total_spent / budget) * 100
        print(f"Remaining Budget: Rs. {remaining:10.2f} ({pct_used:.1f}% utilized - Within Budget)")


def calculate_analytics():
    """Computes summary analytics: totals, averages, category-wise breakdown, and daily trends."""
    expenses = load_expenses()
    if not expenses:
        print("\nNo data to analyze. Please add some expenses first.")
        return

    total_exp = sum(exp["amount"] for exp in expenses)
    count = len(expenses)
    avg_exp = total_exp / count

    # Category-wise aggregation
    cat_summary = {}
    for exp in expenses:
        cat = exp["category"]
        cat_summary[cat] = cat_summary.get(cat, 0.0) + exp["amount"]

    # Month-wise aggregation
    month_summary = {}
    for exp in expenses:
        month = exp["expense_date"][:7]
        month_summary[month] = month_summary.get(month, 0.0) + exp["amount"]

    # Daily aggregation
    daily_summary = {}
    for exp in expenses:
        day = exp["expense_date"]
        daily_summary[day] = daily_summary.get(day, 0.0) + exp["amount"]

    # Highest spending category
    highest_cat = max(cat_summary.items(), key=lambda x: x[1])

    print("\n" + "=" * 50)
    print("        PERSONAL EXPENSE ANALYTICS REPORT        ")
    print("=" * 50)
    print(f"Total Expenditure Recorded : Rs. {total_exp:.2f}")
    print(f"Total Number of Expenses   : {count}")
    print(f"Average Expense per Item   : Rs. {avg_exp:.2f}")
    print(f"Highest Spending Category  : {highest_cat[0]} (Rs. {highest_cat[1]:.2f})")
    
    print("\n--- CATEGORY-WISE SPENDING BREAKDOWN ---")
    for cat, amt in sorted(cat_summary.items(), key=lambda x: x[1], reverse=True):
        share = (amt / total_exp) * 100
        print(f"  {cat:<14} : Rs. {amt:>8.2f} ({share:>5.1f}%)")

    print("\n--- MONTHLY SPENDING SUMMARY ---")
    for m, amt in sorted(month_summary.items()):
        print(f"  {m:<10} : Rs. {amt:>8.2f}")

    print("\n--- RECENT DAILY EXPENSE TREND ---")
    for d in sorted(daily_summary.keys())[-7:]:
        print(f"  {d:<10} : Rs. {daily_summary[d]:>8.2f}")
    print("=" * 50)


def main():
    """Main interactive terminal loop for testing and viva demonstration."""
    while True:
        print("\n==========================================")
        print(" PERSONAL EXPENSE TRACKER & BUDGET SYSTEM ")
        print("==========================================")
        print("1. Add an Expense")
        print("2. View All Recorded Expenses")
        print("3. Delete an Expense")
        print("4. Set Monthly Budget")
        print("5. Check Monthly Budget & Alerts")
        print("6. View Data Analytics & Reports")
        print("7. Exit")
        print("==========================================")
        
        choice = input("Enter your choice (1-7): ").strip()
        if choice == "1":
            add_expense()
        elif choice == "2":
            view_expenses()
        elif choice == "3":
            delete_expense()
        elif choice == "4":
            set_monthly_budget()
        elif choice == "5":
            check_budget_status()
        elif choice == "6":
            calculate_analytics()
        elif choice == "7":
            print("\nThank you for using Personal Expense Tracker. Goodbye!")
            break
        else:
            print("Invalid choice! Please choose an option between 1 and 7.")


if __name__ == "__main__":
    main()
