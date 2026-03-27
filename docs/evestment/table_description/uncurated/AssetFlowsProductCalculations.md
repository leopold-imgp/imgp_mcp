# **AssetFlowsProductCalculations** Table
A table that tracks **product-level asset flows** (e.g., inflows, outflows, net flows) for investment products over time, enabling performance analysis, attribution, and reporting.

## **Key Columns**
- **ProductID**: Unique identifier for each investment product (e.g., mutual fund, ETF, or private equity fund). Likely a **foreign key** referencing a `Products` table.
- **Year**: The year of the recorded data (e.g., 2023). Used for **time-series analysis** and historical comparisons.
- **Month**: The month of the recorded data (e.g., 1, 2, ..., 12). Combined with `Year`, it forms a **temporal key** for tracking monthly flows.
- **Currency**: The currency in which the asset flows are denominated (e.g., USD, EUR). Ensures accurate valuation and reporting across different currencies.


## **Other Columns (Expected or Common in Asset Flow Tables)**
No data found TBD

<!-- *(Note: The provided data snippet lacks explicit key definitions, but these are inferred based on typical asset flow tracking tables.)* -->
<!-- *(Since the provided data is incomplete, these are likely columns based on standard asset flow calculations.)*
- **ProductName**: Name of the investment product (e.g., "Global Equity Fund").
- **AssetClass**: Category of the product (e.g., "Equities," "Fixed Income," "Alternatives").
- **GrossInflows**: Total cash inflows into the product in the given period (currency-denominated).
- **GrossOutflows**: Total cash outflows from the product in the given period (currency-denominated).
- **NetFlows**: Net change in assets (`GrossInflows - GrossOutflows`).
- **AUM_Beginning**: Assets Under Management at the start of the period.
- **AUM_Ending**: Assets Under Management at the end of the period.
- **FlowRate**: Net flows as a percentage of AUM (e.g., `NetFlows / AUM_Beginning`).
- **SourceOfFlows**: Breakdown of inflows/outflows (e.g., "Retail Investors," "Institutional," "Switches").
- **ManagerID**: Identifier for the portfolio manager responsible for the product (foreign key to a `Managers` table).
- **StrategyID**: Identifier for the investment strategy (foreign key to a `Strategies` table).
- **IsActive**: Flag indicating whether the product is currently open for investments (`TRUE`/`FALSE`). -->

---
**Note:** If additional columns exist in the actual table (e.g., `KeyType` or `FieldDescription` in the provided snippet), they should be documented with their specific purpose. The current structure suggests this table is part of a **data dictionary** rather than the full table schema.