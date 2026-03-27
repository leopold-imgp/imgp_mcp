# **ProductCompositeAssets** table
A table that tracks **composite asset performance, account counts, and related metrics** for financial products (e.g., mutual funds, ETFs, or managed portfolios) over time. It stores **monthly snapshots** of assets under management (AUM), account counts, and return metrics, linked to both **products** and their underlying **vehicles** (e.g., sub-funds or strategies).

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for a product (links to the **Products** table).
- **ProductGuid** (PK, FK): Future-proof GUID for product identification (replacing `ProductId` in later versions).
- **Month** (PK): Month of the recorded performance data (e.g., 1–12).
- **Year** (PK): Year of the recorded performance data (combined with `Month` for time-series tracking).
- **VehicleID** (PK, FK): Unique identifier for the **vehicle** (e.g., sub-fund) associated with the product (links to **ProductVehicles**).
- **VehicleGuid** (PK, FK): GUID for the vehicle (future-proofing).

*(Note: The table appears to have a **composite primary key** of `ProductId`, `Month`, `Year`, and `VehicleID`.)*

---

## **Other Columns**
- **VehicleCategory**: Broad classification of the vehicle (e.g., "Equity," "Fixed Income").
- **Vehicle**: Name of the specific vehicle (e.g., "Global Equity Fund").
- **AssetsInComposite**: Total assets (AUM) in the composite for the given period.
- **AccountsInComposite**: Number of accounts in the composite for the given period.
- **DerivedFrom**: (Unclear purpose; may indicate source data or calculation method.)
- **DerivedFromBalanced**: (Binary flag; likely indicates if accounts are "balanced" in some way.)
- **DerivedFromFreeStandingAccounts**: (Binary flag; likely indicates standalone accounts.)
- **DiscretionaryAccounts**: (Binary flag; indicates if accounts are discretionary.)
- **IncludeCashReserves**: (Binary; `1` if cash reserves are included in AUM.)
- **IncludeDiscontinuedAccounts**: (Binary; `1` if discontinued accounts are included.)
- **TotalReturns**: Cumulative or period-specific return percentage.
- **NetReturnDisclosure**: Net return figure (possibly adjusted for fees/taxes).
- **RowHash**: 64-character hash summarizing row contents (used for change detection).

---
### **Key Observations**
- The table supports **time-series analysis** of product performance (via `Month`/`Year`).
- **Vehicle-level granularity** allows tracking of sub-funds or strategies within a product.
- Binary flags (`IncludeCashReserves`, `IncludeDiscontinuedAccounts`) enable **filtering for specific reporting needs**.
- **Future-proofing** with `ProductGuid` and `VehicleGuid` suggests a transition from numeric IDs to GUIDs.