# **ProductSlidingFeeSchedule** table
A table that defines the fee structures for different investment products (e.g., separate accounts, commingled funds, mutual funds) based on asset size tiers. It includes sliding-scale fee schedules, account eligibility criteria, and calculated fees for standardized mandate sizes (e.g., $10M, $25M, etc.).

## **Key Columns**
- **ProductId**: Primary key linking to the `Products` table; uniquely identifies a product.
- **ProductGuid**: Future-proof identifier (replacing `ProductId` in upcoming versions).
- **CurrencyID**: Specifies the currency for the fee schedule (e.g., USD, EUR).
- **SourceID**: Indicates whether fees are provided by the manager (`1`) or calculated by the system (`2`).

## **Columns**
### **General Product & Account Eligibility**
- **SepAccountAvailability**: Availability status for separate accounts (`Open`, `Closed`, `Not Available`).
- **SeparateMinimumAccountSize**: Minimum account size requirement for separate accounts.
- **SeparateMinimumAnnualFee**: Minimum annual fee for separate accounts.
- **SeparateFeesNegotiable**: Whether fees are negotiable (`TRUE`, `FALSE`).
- **NegotiableAcctSize**: Asset level at which fees become negotiable.
- **SepIncludesCustody**: Whether the fee includes custody charges (`Yes`, `No`).
- **SepPerformanceBasedAvailable**: Availability of performance-based fees (`Yes`, `No`).
- **MostFavoredNation**: Whether the manager adheres to Most Favored Nations pricing (`Yes`, `No`).

### **Separate Account Fee Schedule (Sliding Scale)**
- **SepAcctAssetLevel1–7**: Dollar breakpoints for fee tiers (e.g., $1M, $5M, $10M).
- **SepAcctPct1–7**: Percentage fees for each breakpoint.
- **SepAcctAssetBalance**: Asset level at which the final percentage fee applies.
- **SepAcctAllAssetsAt**: Flat fee if one rate applies to all assets.

### **Commingled Fund (Pooled Fund) Details**
- **PooledFundAvailability**: Availability status (`Open`, `Closed`, `Not Available`).
- **PooledFundMinAcctSize**: Minimum account size for commingled funds.
- **PooledFundMinAnnualFee**: Minimum annual fee for commingled funds.
- **PFIncludesCustody**: Whether custody is included (`Yes`, `No`).
- **PFAcceptsERISA**: Whether ERISA-qualified assets are accepted (`Yes`, `No`).
- **PFAcceptsNonERISA**: Whether non-ERISA assets are accepted (`Yes`, `No`).
- **LiquidityOnPurchases/Sales**: Frequency of asset purchases/withdrawals (`Daily`, `Weekly`, etc.).
- **USCommFundType**: Type of commingled fund (e.g., `Limited Partnership`, `3c7`).
- **RedemptionFeesApply**: Whether redemption fees apply (`Yes`, `No`).
- **RedemptionFeesPct**: Redemption fee percentage.
- **RedemptionTimeframeInDays**: Timeframe for redemption fee applicability.

### **Commingled Fund Fee Schedule (Sliding Scale)**
- **PFAssetLevel1–7**: Dollar breakpoints for fee tiers.
- **PFPct1–7**: Percentage fees for each breakpoint.
- **PFAssetLevelBalance**: Asset level at which the final percentage fee applies.
- **PFAllAssetsAt**: Flat fee if one rate applies to all assets.

### **Mutual Fund Details**
- **MutualFundName**: Name of the mutual fund.
- **MFTickerSymbol**: Ticker symbol of the mutual fund.
- **FeeScheduleForMF**: Whether the expense ratio is for institutional or retail (`Yes`, `No`).
- **IMFIncludesCustody**: Whether custody is included (`Yes`, `No`).
- **MFMinAcctSize**: Minimum account size for mutual funds.
- **MFMinAnnualFee**: Minimum annual fee for mutual funds.
- **MFAllAssetsAt**: Expense ratio for the fund (%).
- **IsFundSubadvised**: Whether the fund is subadvised or distributed by another firm (`Yes`, `No`).
- **MFSubadvisedOrDistributedByFirm1–3**: Names of subadvising/distributing firms.

### **Calculated Fees (Standardized Mandates)**
- **Calc10MMSeparateFees–Calc500MMMutualFundBP**: Precomputed dollar and basis point fees for mandate sizes ($10M, $25M, $50M, $75M, $100M, $200M, $500M) across separate accounts, commingled funds, and mutual funds.

### **Metadata & Integrity**
- **FeeComments**: Additional fee disclosures.
- **RowHash**: A 64-character hash summarizing row contents for change detection.