# **ProductAssetsAndAcctsByClientType** table
A **product-level** table that tracks **assets and account counts** for different **client types** (e.g., Corporate, High Net Worth Individuals, Sovereign Wealth Funds) on a **quarterly basis**. It provides a breakdown of **total, taxable, tax-exempt, and institutional** assets and accounts, segmented by client type, currency, and product.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for a product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future-proof identifier (replacing **ProductId** in upcoming versions).
- **Month** (PK): Month of the record for time-series tracking.
- **Year** (PK): Four-digit year (1995–present) for historical comparisons.
- **CurrencyId** (PK, FK): Ensures AUM is reported in the product’s **base currency** and **USD** (if available).
- **ClientType** (PK): Categorizes clients (e.g., Corporate, Superannuation, Sovereign Wealth Funds).

---

## **Columns**
- **TotalAssets**: Sum of all assets for a given **client type** under the product.
- **TaxableAssets**: Sum of **taxable** assets for the client type.
- **TaxExemptAssets**: Sum of **tax-exempt** assets for the client type.
- **InstitutionalAssets**: Sum of **institutional** assets for the client type.
- **TotalAccounts**: Total number of accounts for the client type.
- **TaxableAccounts**: Number of **taxable** accounts for the client type.
- **TaxExemptAccounts**: Number of **tax-exempt** accounts for the client type.
- **InstitutionalAccounts**: Number of **institutional** accounts for the client type.
- **RowHash**: A **64-character hash** used to detect changes in row contents (for data integrity checks).