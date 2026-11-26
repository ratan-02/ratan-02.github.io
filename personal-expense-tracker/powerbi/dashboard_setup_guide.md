# Power BI Dashboard Setup & Recreation Guide
## Personal Expense Tracker and Budget Dashboard
*DropX Admin Themed Executive Dashboard*

---

### 1. Overview and Aesthetic Theme
The Power BI Dashboard replicates the professional **DropX Admin** design system:
- **Canvas Background**: Soft light grey `#F4F6F9` (100% opacity).
- **Navigation Sidebar**: Left dock `#FFFFFF` or dark slate `#1E222D` with icons for Home, Expenses, Budget, Reports, Settings.
- **Card Panels**: Clean white containers (`#FFFFFF`) with subtle 8px corner radius and light drop-shadow (`#E2E8F0`).
- **KPI Card Palette**:
  - **Purple Card (`#6366F1`)**: Total Spend (`Rs. 6,119.00`)
  - **Green Card (`#10B981`)**: Remaining Budget (`Rs. 1,881.00`)
  - **Cyan Card (`#06B6D4`)**: Monthly Budget (`Rs. 8,000.00`)
  - **Orange Card (`#F59E0B`)**: Budget Utilization (`76.5%`)

---

### 2. Data Source Connection
1. Open **Power BI Desktop**.
2. Click **Get Data** -> **Text/CSV**.
3. Select `../python/sample_expenses.csv`.
4. In Power Query editor, verify data types:
   - `expense_id`: Whole Number
   - `expense_date`: Date
   - `amount`: Decimal Number (Fixed decimal / Currency)
   - `category`: Text
   - `description`: Text
   - `payment_method`: Text
5. Click **Close & Apply**.

---

### 3. DAX Formulas (Create New Measures)

#### A. Total Expenses
```dax
Total_Expense = SUM(sample_expenses[amount])
```

#### B. Monthly Budget Allocation
```dax
Monthly_Budget = 8000.00
```
*(Or dynamically linked via a Budget Table)*

#### C. Remaining Budget
```dax
Remaining_Budget = [Monthly_Budget] - [Total_Expense]
```

#### D. Budget Utilization Rate
```dax
Budget_Utilization = DIVIDE([Total_Expense], [Monthly_Budget], 0)
```

#### E. Average Expense Per Transaction
```dax
Average_Expense = AVERAGE(sample_expenses[amount])
```

#### F. Total Transaction Count
```dax
Transaction_Count = COUNT(sample_expenses[expense_id])
```

#### G. Budget Status Alert Message
```dax
Budget_Status = 
IF(
    [Total_Expense] > [Monthly_Budget],
    "Over Budget by Rs. " & FORMAT([Total_Expense] - [Monthly_Budget], "#,##0.00"),
    "Within Budget (Rs. " & FORMAT([Remaining_Budget], "#,##0.00") & " Left)"
)
```

---

### 4. Visual Layout & Component Mapping

| Visual Type | Chart Title | Fields / Measures | Formatting / Color |
|---|---|---|---|
| **KPI Card 1** | Total Expenditure | `[Total_Expense]` | Accent: `#6366F1` (Indigo/Purple), White Card |
| **KPI Card 2** | Monthly Budget Limit | `[Monthly_Budget]` | Accent: `#06B6D4` (Cyan), White Card |
| **KPI Card 3** | Remaining Budget | `[Remaining_Budget]` | Accent: `#10B981` (Emerald Green), White Card |
| **KPI Card 4** | Budget Utilized (%) | `[Budget_Utilization]` | Accent: `#F59E0B` (Amber/Orange), White Card |
| **Donut / Pie Chart** | Category-wise Spending | Legend: `category`, Values: `[Total_Expense]` | Multi-tone palette, data labels enabled |
| **Clustered Bar Chart** | Payment Method Share | Y-axis: `payment_method`, X-axis: `[Total_Expense]` | Horizontal bar, Cyan `#06B6D4` fill |
| **Line & Area Chart** | Daily Expense Trend | X-axis: `expense_date`, Y-axis: `[Total_Expense]` | Smooth line, Purple `#6366F1`, markers on |
| **Gauge / Bullet Chart** | Budget vs Actual | Value: `[Total_Expense]`, Target: `[Monthly_Budget]` | Target line at 8,000, color turns red if > 100% |
| **Table Visual** | Recent Transactions | `expense_date`, `category`, `description`, `amount`, `payment_method` | Alternating grey rows, Right-aligned amount |
| **Slicer 1** | Category Filter | Field: `category` | Dropdown or Tile style |
| **Slicer 2** | Date Range Filter | Field: `expense_date` | Date range slider (Between) |

---

### 5. Step-by-Step Dashboard Build Instructions
1. **Background**: Select Canvas -> Format page -> Canvas background -> `#F4F6F9`, Transparency: `0%`.
2. **Header Bar**: Add a text block at top left: `"Personal Expense Tracker & Budget Dashboard"` (Segoe UI Bold, 20pt, `#1E293B`).
3. **Cards Row**: Insert 4 Card visuals side by side at `Y=60px`. Set background to `#FFFFFF`, border-radius 8px.
4. **Main Grid**:
   - Place **Donut Chart** (`Category Breakdown`) at left middle.
   - Place **Line Chart** (`Daily Spending Trend`) at right middle.
   - Place **Gauge Chart** (`Budget vs Actual`) alongside KPI cards.
   - Place **Transaction Table** at bottom.
5. Save the file in this folder as `dashboard.pbix`.
