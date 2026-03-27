# **AssetTypes** table
A reference table that categorizes different types of **vehicles** (e.g., mutual funds, ETFs) and **retirement plans** (e.g., 401(k), IRA) that can hold **TD/TR (Trust Department/Trust & Retirement) assets under management (AUM)**. This table helps classify assets for reporting, compliance, and portfolio management.

---

## **Key Columns**
- **AssetTypeID (PK)**: Primary key; a unique identifier for each **Vehicle** or **Plan** type.
- **RowHash**: A 64-character alphanumeric hash used to detect changes in row data (e.g., for data integrity checks or ETL validation).

---

## **Other Columns**
- **AssetType**: The human-readable name of the **Vehicle** or **Plan** (e.g., "Global Equity Fund," "Traditional IRA").
- **IsVehicle**: Boolean (binary) flag indicating whether the entry is a **Vehicle** (e.g., mutual fund, ETF).
- **IsPlan**: Boolean (binary) flag indicating whether the entry is a **Retirement Plan** (e.g., 401(k), Roth IRA).