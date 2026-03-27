# **Performance** table
A table storing historical performance metrics (returns) for financial products/vehicles, broken down by time period (monthly/quarterly), currency, and gross/net of fees. Used for tracking investment performance, benchmarking, and reporting.

---

## **Key Columns**
- **ProductID** (FK): Unique identifier for the product (links to the **Products** table).
- **ProductGuid** (FK): Future-proof GUID alternative to **ProductID** (not yet in use).
- **Month** (PK): Month of the performance record (e.g., 1–12).
- **Year** (PK): Year of the performance record.
- **GrossOrNet** (PK): Flag indicating whether performance is **Gross** (before fees) or **Net** (after fees).
- **QuarterlyOrMonthly** (PK): Specifies if the return is **Quarterly (Q)** or **Monthly (M)**.
- **VehicleID** (PK, FK): Unique identifier for the vehicle (links to **ProductVehicles**).
- **VehicleGuid** (PK, FK): Future-proof GUID alternative to **VehicleID**.
- **CurrencyID** (PK, FK): Currency in which performance is reported (e.g., USD, base product currency).

---

## **Other Columns**
- **RtnInDecimalFmt**: Performance return in decimal format (e.g., 10% = `0.100000`).
- **VehicleCategory**: Broad classification of the vehicle (e.g., "Equity," "Fixed Income").
- **Vehicle**: Name of the specific investment vehicle (e.g., "Global Equity Fund").
- **IsPreliminaryPerformance**: Boolean flag indicating if the performance is **preliminary** (not finalized).
- **RowHash**: 64-character hash summarizing row contents for change detection.