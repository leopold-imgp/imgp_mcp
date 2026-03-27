# **ProductFixedIncomeSectorAllocations_CashManagement**
A time-series table tracking **fixed-income sector allocations** (both long and short positions) for cash management products, broken down by product, year, month, and sector. This table is likely used for portfolio analysis, risk management, and performance attribution in fixed-income strategies.

---

## **Key Columns**
- **ProductId**: Unique identifier for the fixed-income product (primary key).
- **ProductGuid**: Globally unique identifier (GUID) for the product (primary key, alternative to `ProductId`).
- **Year**: The year of the recorded allocation (part of the primary key for time-series tracking).
- **Month**: The month of the recorded allocation (part of the primary key, typically quarter-end or month-end).
- **AllocationSector**: The fixed-income sector (e.g., "Government Bonds," "Corporate Bonds," "Cash Equivalents") to which allocations are assigned (primary key).

*(The combination of `ProductId`, `ProductGuid`, `Year`, `Month`, and `AllocationSector` forms a **composite primary key**.)*

---

## **Other Columns**
- **LongAllocationPercent**: The percentage of the product’s assets allocated **long** (bought) in the specified sector.
- **ShortAllocationPercent**: The percentage of the product’s assets allocated **short** (sold) in the specified sector.
- **RowHash**: A 64-character hash (e.g., SHA-256) summarizing the row’s contents, used for **change detection** (e.g., in ETL processes or data validation).