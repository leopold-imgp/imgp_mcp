# **AssetsUnderManagementSeries** table
A time-series tracking table that records **Assets Under Management (AUM)** for **Target Date (TD) or Target Risk (TR) series** across different investment vehicles/plans, vintage years, and reporting periods. It maintains historical data (without overwriting) to enable trend analysis, performance comparisons, and compliance reporting.

---

## **Key Columns**
- **AssetsUnderManagementID** (PK): Unique identifier for each record, ensuring no duplicates.
- **SeriesID** (FK): Links to a **Target Date/Target Risk Series** (e.g., a fund family’s lifecycle strategy).
- **AssetTypeID** (FK): Identifies the **vehicle/plan type** (e.g., mutual fund, retirement plan) containing the AUM.
- **Month** & **Year**: Time dimension (quarter-end values: 3, 6, 9, 12) for historical tracking.

---

## **Other Columns**
- **SeriesName**: Human-readable name of the series (e.g., "Vanguard Target Retirement 2050").
- **AssetType**: Name of the vehicle/plan (e.g., "Mutual Fund" or "401(k) Plan").
- **NumberOfAccounts**: Count of accounts in the series for the given period.
- **Total_AUM**: Aggregated dollar value of assets under management for the series.
- **RowHash**: Cryptographic hash of the row’s data, used to detect changes (e.g., for data integrity checks).