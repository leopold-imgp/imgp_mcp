# **FirmAssetsAndAcctsByMandateSize** table
A time-series table that tracks **firm-level assets and account counts** segmented by **mandate size ranges** (e.g., small, medium, large mandates). It provides granular insights into how assets and accounts are distributed across different mandate sizes for a given firm, currency, and reporting period (quarter-end).

---

## **Key Columns**
- **FirmId**: Unique identifier for the firm (primary key, foreign key).
- **FirmGuid**: Alternative unique identifier for the firm (primary key, foreign key).
- **Month**: Reporting month, part of the primary key.
- **Year**: Reporting year (ranging from 1995 to present; part of the primary key).
- **CurrencyId**: Currency in which assets are reported (primary key, foreign key; supports base currency and USD).
- **MandateSize**: Categorization of mandate sizes (e.g., "Small," "Medium," "Large"; part of the primary key).

---

## **Other Columns**
- **TotalAssets**: Sum of assets (AUM) within a specific **mandate size range** for the given firm, currency, and reporting period.
- **TotalAccounts**: Count of accounts with investments in a specific **mandate size range** for the given firm, currency, and reporting period.
- **RowHash**: A 64-character hash summarizing row contents, used for detecting changes in data integrity.