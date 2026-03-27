# **ProductFunds** table
A table that tracks fund-level product data, including asset class allocations, product identifiers, and temporal metadata (month/year) for **Target Date (TD) and Target Risk (TR) funds**. It serves as a bridge between product-level details (e.g., `ProductId`, `SeriesID`) and asset class classifications (`AssetClassID`), enabling analysis of fund compositions, vintage-year tracking, and underlying fund structures.

---

## **Key Columns**
- **`ProductFundID`** (PK): Unique identifier for each record, ensuring no duplicates.
- **`AssetClassID`** (FK): Links to an asset class (e.g., equities, bonds) used in TD/TR products.
- **`ProductId`** (FK): Primary key for the `Products` table, identifying the fund.
- **`ProductGuid`** (FK): Future-proof identifier (replacing `ProductId` in later versions).
- **`SeriesID`** (FK): Identifies a **Target Date/Target Risk Series**, grouping related products (e.g., a 2050 TD series with multiple vintage years).
- **`Month` & `Year`**: Temporal reference for fund data (e.g., monthly snapshots).

---

## **Other Columns**
- **`AssetClass`**: Human-readable name of the asset class (e.g., "Global Equities").
- **`FundProduct`**: Name/description of the fund product (e.g., "Vanguard Target Retirement 2050").
- **`VehicleTypeID`**: Identifier for the fund’s legal/structural type (e.g., mutual fund, ETF).
- **`VehicleType`**: Descriptive name of the fund’s vehicle type (e.g., "Mutual Fund").
- **`FundProductUnderlying`**: The underlying fund(s) backing the product (e.g., "Vanguard Total Stock Market Index Fund").
- **`RowHash`**: 64-character hash summarizing row contents; used to detect changes in data.