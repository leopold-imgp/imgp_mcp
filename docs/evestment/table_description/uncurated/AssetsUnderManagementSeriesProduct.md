# **AssetsUnderManagementSeriesProduct** table
A time-series table tracking **Assets Under Management (AUM)** for specific **product-series combinations** (e.g., target-date funds, risk-based series) across different asset types, months, and years. It provides granular AUM metrics, account counts, and product metadata for performance analysis, reporting, and compliance.

---

## **Key Columns**
- **SeriesID** (PK, FK): Unique identifier for a **series** (e.g., a target-date fund series like "Vanguard Target Retirement 2050").
- **ProductID** (PK, FK): Unique identifier for a **specific product** within a series (e.g., a single fund in the series).
- **ProductGuid** (PK, FK): Globally unique identifier (GUID) for the product, often used for cross-system references.
- **AssetTypeID** (PK, FK): Foreign key linking to an **asset type** (e.g., equity, fixed income, mixed).
- **Month** (PK): Month of the record (typically quarter-end: 3, 6, 9, 12).
- **Year** (PK): Year of the record, combined with `Month` to form a **time-series composite key**.

*(Note: The table appears to use a **composite primary key** of `SeriesID + ProductID + ProductGuid + AssetTypeID + Month + Year`.)*

---

## **Other Columns**
- **AssetsUnderManagementID**: Unique identifier for the AUM record (likely auto-generated or derived from other keys).
- **SeriesName**: Human-readable name of the series (e.g., "Fidelity Freedom 2060").
- **AssetType**: Descriptive name of the asset type (e.g., "Balanced", "Equity", "Bond").
- **NumberOfAccounts**: Count of accounts invested in this **product-series-asset type combination** for the given month/year.
- **Total_AUM**: The **total assets under management** for the specified product-series-asset type, reported in **base currency** (e.g., USD).
- **RowHash**: A **64-character hash** (e.g., SHA-256) summarizing the row’s data for **change detection** (used in ETL/validation processes).