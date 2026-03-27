# **ProductFixedIncomeAllocationsExCash** table
A time-series table tracking fixed-income product allocations (excluding cash) across geographic sectors (US, Non-US Developed, and Emerging Markets). It records both actual allocations and policy-based maximum limits for each sector, enabling analysis of compliance, risk exposure, and portfolio composition over time.

---

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key linking to the `Products` table).
- **ProductGuid**: Future-proof identifier (planned replacement for `ProductId`).
- **Month**: Month of the record (valid values: 3, 6, 9, 12, typically quarter-end).
- **Year**: Year of the record (range: 1995–present).
- **StrategyCode**: Sector classification code (primary key, defines the hierarchy level of the sector).
- **ParentStrategyCode**: Parent sector code (establishes sector hierarchy, e.g., "Global Fixed Income" → "US Corporate Bonds").

---

## **Columns**
- **Name**: Human-readable name of the sector (e.g., "US Corporate Bonds").
- **USValue**: Current allocation percentage to the US for the sector.
- **MaxUSValue**: Policy-defined maximum allocation percentage for the US.
- **NonUSValue**: Current allocation percentage to Non-US Developed Markets.
- **MaxNonUSValue**: Policy-defined maximum allocation percentage for Non-US Developed Markets.
- **EmergingMarketValue**: Current allocation percentage to Emerging Markets.
- **MaxEmergingMarketValue**: Policy-defined maximum allocation percentage for Emerging Markets.
- **Total**: Sum of all geographic allocations (should equal 100% for the sector).
- **RowHash**: 64-character hash for detecting row changes (used for data integrity checks).