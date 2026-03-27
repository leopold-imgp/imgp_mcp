# **FirmAssetsAndAcctsByAssetClass** table
A time-series table tracking **firm-level asset allocations and account counts by asset class** (e.g., equity, fixed income, alternatives) for a given month/year. It provides granular breakdowns of assets under management (AUM) across different investment categories, enabling performance analysis, risk assessment, and strategic decision-making.

---

## **Key Columns**
- **FirmID**: Unique identifier for the firm (primary/foreign key).
- **FirmGuid**: Alternative unique identifier for the firm (primary/foreign key).
- **Month**: Month of the record (quarter-end values: 3, 6, 9, 12; part of the primary key).
- **Year**: Year of the record (1995–present; combines with `Month` for time-series tracking).
- **CurrencyId**: Currency identifier (primary/foreign key) for AUM reporting (base currency + USD where available).
- **Category**: Investment vehicle type (e.g., mutual funds, hedge funds, private equity).

*(Composite primary key: `FirmID`, `FirmGuid`, `Month`, `Year`, `CurrencyId`, `Category`.)*

---

## **Columns**
- **Equity**: Total assets invested in equities (stocks, ETFs, etc.).
- **FixedIncome**: Total assets in fixed-income securities (bonds, treasuries, etc.).
- **Balanced**: Total assets in balanced mandates (mixed equity/fixed-income strategies).
- **Alternatives**: Total assets in alternative investments (hedge funds, private equity, commodities, etc.).
- **Other**: Total assets in unspecified or residual categories not covered above.
- **RowHash**: 64-character hash summarizing row contents (used for change detection).