# **ProductAssetsAndAcctsByRegion** table
A time-series table tracking **product-level assets and account counts by region**, broken down by quarter and currency. It provides granular regional insights (including country-level details for Europe) into product performance, enabling regional asset allocation analysis, compliance reporting, and cross-border comparisons.

---

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key linking to the **Products** table).
- **ProductGuid**: Future-proof identifier (planned replacement for **ProductId** in upcoming versions).
- **Month**: Quarter-end month (3=Q1, 6=Q2, 9=Q3, 12=Q4) – part of the composite primary key.
- **Year**: Four-digit year (1995–present) – combined with **Month** for temporal tracking.
- **CurrencyId**: Currency code (primary key, foreign key) for base currency and USD conversions.
- **Region**: Geographic region (e.g., "Europe," "North America," or country-level for Europe) – part of the composite primary key.

---

## **Other Columns**
- **AssetsDomicile**: Total assets (in **millions of the product’s base currency**) domiciled in the specified region.
- **AccountsDomicile**: Total number of accounts associated with the product in the given region.
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes in data integrity checks.