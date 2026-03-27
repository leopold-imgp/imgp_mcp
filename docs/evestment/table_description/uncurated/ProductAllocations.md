# **ProductAllocations** table
A table that tracks the asset class allocations for **Target Date (TD)** and **Target Risk (TR)** investment products, including vintage-year-specific allocations and historical allocation percentages. This table supports dynamic portfolio construction, performance analysis, and compliance reporting for retirement-focused funds.

---

## **Key Columns**
- **ProductAllocationID** (PK): Unique identifier for each allocation record, ensuring no duplicates.
- **AssetClassID** (FK): Links to a specific asset class (e.g., equities, bonds, cash) used in TD/TR products.
- **ProductId** (FK): Identifies the specific product (e.g., a 2035 Target Date Fund) and links to the **Products** table.
- **ProductGuid** (FK): Future-proof identifier (replacing **ProductId** in later versions).
- **SeriesID** (FK): Groups related TD/TR products under a single investment manager’s series (e.g., "Vanguard Target Retirement Series").
- **Year** & **Month**: Time-based fields (quarter-end snapshots) for historical tracking of allocations without overwriting past data.

---

## **Other Columns**
- **RetirementYear**: The target retirement year for the product (e.g., 2035 for a "2035 Target Date Fund").
- **AllocationValue**: Percentage (%) allocated to the asset class (e.g., 60% equities, 30% bonds).
- **DedicatedFund**: Flag indicating whether the allocation is part of a dedicated fund structure.
- **RowHash**: A 64-character hash (e.g., SHA-256) summarizing row contents for change detection (e.g., data integrity checks).