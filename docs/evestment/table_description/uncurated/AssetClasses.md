# **AssetClasses** table
A reference table that defines and categorizes asset classes used in financial products (e.g., Target Date or Target Risk funds). It provides standardized identifiers and metadata for asset allocation modeling, reporting, and client-facing data feeds.

---

## **Key Columns**
- **AssetClassID (PK)**: Primary key; a unique identifier for each asset class (e.g., "Equities," "Fixed Income," "Cash"). Used in product configurations and data feeds.

---

## **Columns**
- **AssetClass**: Human-readable name of the asset class (e.g., "Global Equities," "US Bonds").
- **DisplayOrder**: Internal sequencing field for sorting asset classes in the eVestment Global DB (not exposed to clients).
- **IsTotal**: Boolean flag indicating whether the asset class should be included in JavaScript summation fields (internal use only).
- **JavaSumFields**: Internal field for JavaScript-based aggregation logic (not for client consumption).
- **VehicleChosenLast**: Internal field (purpose unspecified; likely related to product selection logic).
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes in the table (e.g., for data validation or ETL processes).