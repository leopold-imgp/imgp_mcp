# **ProductAssetsAndAcctsByMandateSize** table
A time-series table that tracks **assets under management (AUM) and account counts** for financial products, segmented by **mandate size ranges** (e.g., small, medium, large). It provides quarterly snapshots of product performance, enabling analysis of how assets and accounts are distributed across different mandate sizes.

---

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key linking to the `Products` table).
- **ProductGuid**: Future-proof identifier (planned replacement for `ProductId`).
- **Month**: Month of the record for time-series tracking (part of the primary key).
- **Year**: Four-digit year (e.g., 2023) for temporal reference (part of the primary key).
- **CurrencyId**: Currency code (primary key, foreign key) indicating whether AUM is reported in the product’s base currency or USD.
- **MandateSize**: Categorical range (e.g., "Small," "Medium," "Large") defining the size of client mandates (part of the primary key).

---

## **Other Columns**
- **TotalAssets**: Sum of assets (AUM) for all accounts within a given **mandate size** and **product** for the specified quarter.
- **TotalAccounts**: Count of accounts with investments in the specified **mandate size** and **product** for the quarter.
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes in data integrity.