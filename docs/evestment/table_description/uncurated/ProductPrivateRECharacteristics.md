# **ProductPrivateRECharacteristics** table
A time-series table storing quarterly financial and operational characteristics of private real estate (RE) products, including capital commitments, asset allocation, leverage, debt structure, and property lifecycle metrics. The table enables historical tracking of product performance, risk exposure, and investment strategy evolution.

---

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to the `Products` table, uniquely identifying each private RE product.
- **ProductGuid**: Future-proof identifier (replacing `ProductId` in upcoming versions).
- **Month**: Quarterly reference (3, 6, 9, 12) for time-series tracking (e.g., Q1, Q2).
- **Year**: Year of the recorded data, combined with `Month` to form a composite primary key for historical analysis.

---

## **Columns**
### **Capital & Asset Metrics**
- **CommittedAssets**: Total capital pledged to the fund (distinct from invested capital).
- **InvestedAssets**: Current capital deployed in assets.
- **UncommittedCash**: Available but unallocated cash reserves.

### **Property Portfolio**
- **NumberOfProperties**: Total properties in the portfolio.
- **PropertyAge_*Pct/Assets/Accts**: Breakdown of assets/accounts by property age brackets (<5yrs, 5–10yrs, 10–20yrs, >20yrs).
- **PropertyLifeCycle_*Pct/Assets/Accts**: Allocation by lifecycle stage (pre-development, development, redevelopment, leasing, operating, other).

### **Leverage & Debt Structure**
- **CurrentLeverageRatio**: Borrowed capital as a % of total assets.
- **MaxAllowableLeverageRatio**: Maximum permitted leverage.
- **DebtMarkedtoMarket**: % of debt valued at market rates (vs. book value).
- **DebtMarkedFrequency**: How often debt is revalued.
- **AverageMaturityDebt**: Weighted average time to debt maturity.
- **PctFixedRateDebt/PctFloatingRateDebt**: % of debt with fixed/floating rates.
- **WeightedAvgCostOfDebt**: Average interest cost of debt.

### **Financial Structure**
- **FinancialStructure_*Pct/Assets/Accts**: Allocation by structure type (unleveraged equity, leveraged equity, equity mortgage, conventional mortgage, convertible debt, mezzanine debt, hybrid debt, purchase options).

### **Metadata**
- **RowHash**: 64-character hash summarizing row contents for change detection.