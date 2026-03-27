# **RankedBalancedHoldings** table
A table that tracks the **ranked performance and allocation weights** of investment products (e.g., funds, portfolios) over time, likely for benchmarking, performance analysis, or portfolio construction. It provides a time-series view of how products are ranked and weighted in a balanced portfolio (e.g., top-performing assets, risk-adjusted allocations).

---

## **Key Columns**
- **ProductId**: Unique identifier for each investment product (e.g., fund, ETF, or portfolio).
- **ProductGuid**: Globally unique identifier (GUID) for the product, ensuring no duplicates across systems.
- **Month**: The month of the recorded data (typically end-of-month or quarter-end).
- **Year**: The year of the recorded data, combined with `Month` to form a **composite primary key** for time-series tracking.
- **Rank**: The product’s performance or allocation rank (e.g., 1 = top-ranked, higher numbers = lower rank).

*(Note: `RowHash` is not a key column but serves as a checksum for row integrity.)*

---

## **Other Columns**
- **Name**: The human-readable name of the product (e.g., "Global Equity Fund").
- **Weight**: The allocation weight (percentage or absolute value) of the product in the balanced portfolio (e.g., 15% of total assets).
- **RowHash**: A 64-character alphanumeric hash (e.g., SHA-256) summarizing the row’s contents, used to detect changes in data integrity.