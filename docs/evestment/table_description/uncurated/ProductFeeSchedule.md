# **ProductFeeSchedule** table
A table that defines the fee structures for different investment products (Separate Accounts, Commingled Funds, and Mutual Funds). It includes tiered fee schedules, minimum account sizes, availability status, and calculated fees for standardized mandate sizes (e.g., $10M, $25M, etc.).

---

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to the **Products** table, uniquely identifying each product.
- **ProductGuid**: Future-proof identifier (replacing **ProductId** in upcoming versions).
- **SepAccountAvailability**: Availability status for Separate Accounts (`Open`, `Closed`, `Not Available`).
- **CommFundAvailability**: Availability status for Commingled Funds (`Open`, `Closed`, `Not Available`).

---

## **Columns**

### **Product & Account Details**
- **SepMinimumAccountSize**: Minimum account size (if applicable) for Separate Accounts.
- **SepMinimumAnnualFee**: Minimum annual fee (if applicable) for Separate Accounts.
- **SepIncludesCustody**: Whether the fee includes custody charges (`Yes`, `No`).
- **SepPerformanceBasedAvailable**: Whether a performance-based fee is available (`Yes`, `No`).
- **MostFavoredNation**: Whether the manager adheres to Most Favored Nations pricing (`Yes`, `No`).

### **Separate Account Fee Schedule**
- **SepDollars1–SepDollars7**: Tiered dollar breakpoints for fee calculation.
- **SepRate1–SepRate7**: Corresponding percentage rates for each breakpoint.
- **SepBalanceRate**: Fee rate applied to assets beyond the highest breakpoint.
- **SepAllAssets**: Flat fee applied to all assets (if applicable).

### **Commingled Fund Fee Schedule**
- **CFMinimumAccountSize**: Minimum account size (if applicable) for Commingled Funds.
- **CFMinimumAnnualFee**: Minimum annual fee (if applicable) for Commingled Funds.
- **CFIncludesCustody**: Whether the fee includes custody charges (`Yes`, `No`).
- **CFErisa**: Whether the fund accepts ERISA-qualified assets (`Yes`, `No`).
- **CFNonErisa**: Whether the fund accepts non-ERISA assets (`Yes`, `No`).
- **CFDollars1–CFDollars7**: Tiered dollar breakpoints for fee calculation.
- **CFRate1–CFRate7**: Corresponding percentage rates for each breakpoint.
- **CFBalanceRate**: Fee rate applied to assets beyond the highest breakpoint.
- **CFAllAssets**: Flat fee applied to all assets (if applicable).

### **Mutual Fund Details**
- **MutualFundName**: Name of the mutual fund.
- **MFTickerSymbol**: Ticker symbol of the mutual fund.
- **FeeScheduleForMF**: Whether the expense ratio is for Institutional or Retail (`Yes`, `No`).
- **IMFMinimumAccountSize**: Minimum account size (if applicable) for Mutual Funds.
- **IMFMinimumAnnualFee**: Minimum annual fee (if applicable) for Mutual Funds.
- **IMFIncludesCustody**: Whether the fee includes custody charges (`Yes`, `No`).
- **InsMutualFund**: Whether the fund is open or closed (`Yes`, `No`).
- **IMFExpenseRatio**: Expense ratio for the fund (%).
- **IsFundSubadvised**: Whether the fund is subadvised or distributed by another firm (`1=Yes`, `0=No`).
- **SubadvisedOrDistributedByFirm1–3**: Names of firms subadvising or distributing the fund (if applicable).

### **Calculated Fees (Standardized Mandates)**
- **Calc10mmSADollars–Calc100mmSADollars**: Calculated dollar fees for Separate Accounts at $10M, $25M, $50M, $75M, and $100M.
- **Calc10mmCFDollars–Calc100mmCFDollars**: Calculated dollar fees for Commingled Funds at the same mandate sizes.
- **Calc10mmIMFDollars–Calc100mmIMFDollars**: Calculated dollar fees for Mutual Funds at the same mandate sizes.
- **Calc10mmSABPs–Calc100mmSABPs**: Calculated basis point fees for Separate Accounts.
- **Calc10mmCFBPs–Calc100mmCFBPs**: Calculated basis point fees for Commingled Funds.
- **Calc10mmIMFBPs–Calc100mmIMFBPs**: Calculated basis point fees for Mutual Funds.

### **Miscellaneous**
- **FeeComments**: Additional fee disclosures (text field).
- **RowHash**: A 64-character hash summarizing row contents for change detection.