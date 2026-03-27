# **FirmFinancialInformation** Table

A time-series financial database storing quarterly financial metrics for firms and their parent companies, including income statement and balance sheet data. The table captures historical financial performance (e.g., revenue, EBITDA, net income) at both the firm and parent company levels, enabling trend analysis, financial health assessment, and comparative benchmarking.

---

## **Key Columns**
- **FirmID**: Unique identifier for the firm (primary key, foreign key).
- **FirmGuid**: Alternative unique identifier for the firm (primary key, foreign key).
- **Month**: The exact month of the record.
- **Year**: Reporting year (primary key).
- **CurrencyId**: Currency code for financial reporting (primary key, foreign key linking to a `Currency` table).

---

## **Columns**

### **Firm-Level Financials**
- **CompanyType**: Name of the company (appears mislabeled; likely should be `CompanyName`).
- **SourceId**: Identifier for the data source.
- **GrossRevenue**: Total revenue from all operations.
- **PctRevFromPerfFees**: Percentage of revenue derived from performance fees.
- **EBITDA**: Earnings before interest, taxes, depreciation, and amortization.
- **InterestIncome**: Income from interest-bearing assets.
- **InterestExpense**: Expenses from interest-bearing liabilities.
- **NetIncome**: Profit after all expenses and taxes.
- **Cash**: Cash and cash equivalents on the balance sheet.
- **Investments**: Invested assets (e.g., securities, real estate).
- **Debt**: Total liabilities (e.g., loans, bonds).
- **PVofLeaseObl**: Present value of lease obligations.
- **Equity**: Shareholders' equity (assets minus liabilities).
- **GrossRevenueAssetMgmtDivision**: Revenue from the asset management division.
- **NetIncomeAssetMgmtDivision**: Net income from asset management.

### **Parent Company Financials**
- **PARENT_GrossRevenue**: Parent company’s total revenue.
- **PARENT_PctRevenueFromPerfFees**: Parent’s performance fee revenue percentage.
- **PARENT_EBITDA**: Parent’s EBITDA.
- **PARENT_InterestIncome**: Parent’s interest income.
- **PARENT_InterestExpense**: Parent’s interest expense.
- **PARENT_NetIncome**: Parent’s net income.
- **PARENT_CashParent**: Parent’s cash and equivalents.
- **PARENT_Investments**: Parent’s invested assets.
- **PARENT_Debt**: Parent’s total debt.
- **PARENT_PVofLeaseObl**: Parent’s lease obligations (present value).
- **PARENT_Equity**: Parent’s shareholders’ equity.
- **PARENT_GrossRevenueAssetMgmtDivision**: Parent’s asset management revenue.
- **PARENT_NetIncomeAssetMgmtDivision**: Parent’s asset management net income.

### **Metadata**
- **RowHash**: A 64-character hash summarizing row contents for change detection.