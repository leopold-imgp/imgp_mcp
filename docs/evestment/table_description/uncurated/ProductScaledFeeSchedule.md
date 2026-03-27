# **ProductScaledFeeSchedule** table
A table that defines the fee structures for different investment products (e.g., separate accounts, commingled funds, mutual funds) based on asset size tiers. It includes both static fee schedules (e.g., breakpoints, minimums) and dynamically calculated fees for standardized mandate sizes (e.g., $10M, $50M, $100M).

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to the **Products** table, uniquely identifying a product.
- **ProductGuid**: A globally unique identifier (GUID) for the product.
- **CurrencyId**: Foreign key referencing the currency used for fee calculations (e.g., USD, EUR).

## **Columns**

### **General Product & Fee Structure**
- **SourceId**: Indicates whether fees were provided by the manager (`1`) or calculated by the system (`2`).
- **AssetLevelForScaledFees**: The minimum asset level required to qualify for the scaled fee schedule.
- **SepAccountAvailability**: Availability status of the separate account (`Open`, `Closed`, `Not Available`).
- **SepMinAcctSize**: Minimum account size (if applicable) for separate accounts.
- **SepMinAnnualFee**: Minimum annual fee (if applicable) for separate accounts.
- **SepFeesNegotiable**: Whether fees are negotiable (`TRUE`, `FALSE`).
- **NegotiableAcctSize**: Asset level at which fees become negotiable.
- **SepIncludesCustody**: Whether the fee includes custody charges (`Yes`, `No`).
- **SepPerformanceBasedAvailable**: Whether performance-based fees are available (`Yes`, `No`).
- **MostFavoredNation**: Whether the manager adheres to most-favored-nation pricing (`TRUE`, `FALSE`).

### **Separate Account Fee Breakpoints**
- **SepAcctAssetLevel1–7**: Dollar breakpoints for sliding fee schedules (e.g., $1M, $5M, $10M).
- **SepAcctPct1–7**: Percentage fee rates corresponding to each breakpoint.
- **SepAcctAssetBalance**: Asset level at which the final percentage fee applies.
- **SepAcctAllAssetsAt**: Flat fee applied to all assets (if no tiered structure).

### **Commingled Fund (Pooled Fund) Details**
- **PooledFundAvailability**: Availability status (`Open`, `Closed`, `Not Available`).
- **PooledFundMinAcctSize**: Minimum account size (if applicable).
- **PooledFundMinAnnualFee**: Minimum annual fee (if applicable).
- **PFIncludesCustody**: Whether fees include custody (`Yes`, `No`).
- **PFAcceptsERISA**: Whether the fund accepts ERISA-qualified assets (`Yes`, `No`).
- **PFAcceptsNonERISA**: Whether the fund accepts non-ERISA assets (`Yes`, `No`).
- **LiquidityOnPurchases/Sales**: Frequency of allowed purchases/withdrawals (`Daily`, `Weekly`, etc.).
- **USCommFundType**: Type of commingled fund (e.g., `Limited Partnership`, `DE Bus. Trust`).
- **RedemptionFeesApply**: Whether redemption fees apply (`TRUE`, `FALSE`).
- **RedemptionFeesPct**: Redemption fee percentage (if applicable).
- **RedemptionTimeframeInDays**: Timeframe (in days) for redemption fee application.
- **PFPerformanceBasedFeeAvailable**: Whether performance-based fees are available (`TRUE`, `FALSE`).

### **Commingled Fund Fee Breakpoints**
- **PFAssetLevel1–7**: Dollar breakpoints for sliding fee schedules.
- **PFPct1–7**: Percentage fee rates corresponding to each breakpoint.
- **PFAssetLevelBalance**: Asset level at which the final percentage fee applies.
- **PFAllAssetsAt**: Flat fee applied to all assets (if no tiered structure).

### **Mutual Fund Details**
- **MutualFundName**: Name of the mutual fund.
- **MFTickerSymbol**: Ticker symbol of the mutual fund.
- **MutualFundAvailability**: Whether a mutual fund vehicle exists (`Yes`, `No`).
- **InsMutualFund**: Whether the fund is open (`1=Yes`, `0=No`).
- **IMFIncludesCustody**: Whether fees include custody (`Yes`, `No`).
- **MFMinAcctSize**: Minimum account size (if applicable).
- **MFMinAnnualFee**: Minimum annual fee (if applicable).
- **MFAllAssetsAt**: Expense ratio for the fund (%).
- **MFPerformanceBasedFeesAvailable**: Whether performance-based fees exist.
- **MFEntryFee**: Entry fee for the mutual fund.
- **MFRedemptionFeesApply**: Whether redemption fees apply (`TRUE`, `FALSE`).
- **MFRedemptionFeesPct**: Redemption fee percentage (if applicable).
- **MFRedemptionTimeframeInDays**: Timeframe (in days) for redemption fee application.
- **IsMFSubadvised**: Whether the fund is subadvised by another firm (`TRUE`, `FALSE`).
- **MFSubadvisedOrDistributedByFirm1–3**: Names of subadvisors/distributors (if applicable).

### **Calculated Fees (Standardized Mandates)**
- **Calc10MMSeparateFees–Calc500MMMutualFundBP**: Precomputed dollar and basis point fees for standard mandate sizes ($10M, $25M, $50M, $75M, $100M, $200M, $500M) across separate accounts, commingled funds, and mutual funds.

### **Metadata**
- **RowHash**: A 64-character hash summarizing row contents for change detection.