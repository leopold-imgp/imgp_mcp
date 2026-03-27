# **FirmAssetsAndAcctsByClientType** table
A time-series table that tracks **firm-level asset and account metrics segmented by client type** (e.g., retail, institutional, taxable, tax-exempt). It provides granular breakdowns of assets and account counts, enabling analysis of client segmentation, tax exposure, and institutional vs. retail distribution.

---

## **Key Columns**
- **FirmID**: Unique identifier for the firm (primary key, foreign key).
- **FirmGuid**: Globally unique identifier (GUID) for the firm (primary key, foreign key).
- **Month**: Month of the data snapshot (part of the primary key, typically quarter-end: 3, 6, 9, 12).
- **Year**: Year of the data snapshot (combined with `Month` for time-series tracking).
- **CurrencyId**: Currency identifier (primary key, foreign key) to ensure accurate AUM reporting in base currency and USD (if available).
- **ClientType**: The dominant client type for the product (e.g., retail, institutional) (primary key).

---

## **Columns**
- **TotalAssets**: Aggregate value of all assets under management (AUM) for the firm/product.
- **TaxableAssets**: Total value of assets subject to taxation.
- **TaxExemptAssets**: Total value of tax-exempt assets.
- **InstitutionalAssets**: Total value of assets held by institutional clients.
- **TotalAccounts**: Total number of accounts under management.
- **TaxableAccounts**: Number of accounts with taxable assets.
- **TaxExemptAccounts**: Number of accounts with tax-exempt assets.
- **InstitutionalAccounts**: Number of accounts held by institutional clients.
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.