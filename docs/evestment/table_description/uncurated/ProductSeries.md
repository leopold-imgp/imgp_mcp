# **ProductSeries** table
A junction table linking **Product** records to **Series** (e.g., Target Date or Target Risk Series) to define which products belong to which investment series. Used for portfolio classification, risk profiling, and product categorization.

---

## **Key Columns**
- **SeriesId (PK, FK)**: Unique identifier for a **Series** (e.g., a Target Date Series like "2050 Retirement"). Links to the **Series** table.
- **ProductId (PK, FK)**: Unique identifier for a **Product** (e.g., a mutual fund or ETF). Links to the **Products** table.
- **ProductGuid (PK, FK)**: Future-proof alternative to `ProductId` (planned for future versions). May replace `ProductId` in later database iterations.

*(Note: The table appears to have a **composite primary key** on `(SeriesId, ProductId, ProductGuid)`.)*

---

## **Other Columns**
- **RowHash**: A 64-character alphanumeric hash summarizing the row’s contents. Used for **change detection** (e.g., identifying updates in ETL pipelines).