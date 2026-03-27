# **ProductTaxEfficiency** table
A table that evaluates and documents the tax efficiency of investment products, including strategies, structures, and practices that minimize tax liabilities for investors. It captures both qualitative and quantitative factors influencing tax-adjusted performance, compliance, and reporting.

---

## **Key Columns**
- **EvestmentProductId**: A unique identifier for the investment product (likely a primary key).
- **EvestmentProductGuid**: A globally unique identifier (GUID) for the investment product (likely a primary key and foreign key referencing another table).
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.

---

## **Columns**
### **Tax Efficiency Classification & Structure**
- **IsTaxEfficientInvestment**: Boolean flag indicating whether the strategy is tax-efficient for investors.
- **TaxEfficiencyDescription**: Text explaining why the strategy is or isn’t tax-efficient.
- **HasDifferentPooledFunds**: Boolean flag indicating if the strategy uses different pooled funds for different investor groups (e.g., tax rates).
- **DifferentPooledFundsSpecify**: Text detailing which tax rates/investor groups have distinct pooled funds.
- **HasSegregatedMandates**: Boolean flag indicating if the strategy uses segregated mandates managed to an after-tax objective.
- **SegregatedMandatesTaxRates**: Text describing tax rates applied to segregated mandates.

### **Franking Credits & Dividend Strategies**
- **FrankingCreditsDescription**: Overview of tax efficiency related to franking credits (Australia-specific tax benefits).
- **FrankingCredits_HighDividendYields**: Importance of buying shares with high dividend yields to maximize franking credits.
- **FrankingCredits_45DayRule**: Importance of adhering to the 45-day rule (holding period for franking credit eligibility).
- **FrankingCredits_FullyFrankedDividends**: Importance of investing in fully franked dividends.
- **FrankingCredits_OffMarketBuybacks**: Importance of participating in off-market buybacks for franking credit optimization.
- **FrankingCredits_OtherMethods**: Other methods used to maximize franking credits.
- **FrankingCredits_OtherDescription**: Additional details on non-standard franking credit strategies.

### **Tax-Lot Management & Holding Periods**
- **HoldingPeriodImportance**: How holding periods influence tax efficiency when selling securities.
- **TaxLotManagementDescription**: Practices for managing tax lots (e.g., FIFO, LIFO, specific identification).
- **TaxLotAccountingConvention**: The accounting method used for tax-lot tracking.

### **Share Buybacks & Decision Processes**
- **DecisionProcessForPooledFunds**: Process for participating in share buybacks for pooled funds.
- **DecisionProcessForSegregatedMandates**: Process for participating in share buybacks for segregated mandates.
- **ShareBuyBacks**: Expectations for future changes in share buyback strategies.

### **Tax Reporting & Compliance**
- **TaxRelatedIssueManagement**: How back-office systems link to custodians for tax-related issues.
- **MethodReportTaxAdjPerformance**: Primary method used to report tax-adjusted performance.
- **MethodReportTaxAdjPerformanceOther**: Alternative methods for reporting tax-adjusted performance.
- **DoesMeasurementComply**: Boolean flag indicating compliance with IFSA/FSC (Investment Funds Service Association / Financial Services Council) guidelines.
- **BenchmarkAfterTaxStrategy**: How the strategy benchmarks its after-tax return approach.
- **AbleToReportReturns**: Boolean flag indicating if the strategy can report after-tax returns.
- **AfterTaxSurveyParticipation**: Boolean flag indicating willingness to participate in after-tax performance surveys.