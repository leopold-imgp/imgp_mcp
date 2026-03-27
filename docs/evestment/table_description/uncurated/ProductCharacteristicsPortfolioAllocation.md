# **ProductCharacteristicsPortfolioAllocation** table
A time-series table tracking the asset allocation breakdown of individual investment products (e.g., mutual funds, ETFs, or managed portfolios) across different asset classes. It provides a historical view of how product portfolios were structured (both long and short positions) at a monthly/yearly granularity.

---

## **Key Columns**
- **ProductId**: Unique identifier for each investment product (e.g., fund, ETF, or portfolio).
- **ProductGuid**: Globally unique identifier (GUID) for the product, ensuring cross-system consistency.
- **Month**: The month-end date for the allocation snapshot (part of the composite primary key).
- **Year**: The year of the allocation snapshot (combined with `Month` to form a time-series key).

*(Note: The table uses a **composite primary key** of `ProductId`, `ProductGuid`, `Month`, and `Year` to uniquely identify each allocation record.)*

---

## **Columns**
### **Allocation Breakdown (Long Positions)**
- **AllocationEquity**: Percentage of the portfolio allocated to equities (stocks).
- **AllocationFixedIncome**: Percentage allocated to fixed-income assets (bonds, treasuries, etc.).
- **AllocationCommodities**: Percentage allocated to commodities (gold, oil, agricultural products, etc.).
- **AllocationCash**: Percentage held in cash or cash equivalents.
- **AllocationOther**: Percentage allocated to other asset classes (e.g., real estate, private equity, alternative investments).

### **Allocation Breakdown (Short Positions)**
- **AllocationEquityShort**: Percentage of the portfolio in short equity positions.
- **AllocationFixedIncomeShort**: Percentage in short fixed-income positions.
- **AllocationCommoditiesShort**: Percentage in short commodity positions.
- **AllocationCashShort**: Percentage in short cash positions (uncommon, but included for completeness).
- **AllocationOtherShort**: Percentage in short positions for other asset classes.

### **Metadata**
- **RowHash**: A 64-character hash (e.g., SHA-256) summarizing the row’s contents, used for detecting changes in the data (e.g., in ETL pipelines or data validation).