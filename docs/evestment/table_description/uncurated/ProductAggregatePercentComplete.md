# **ProductAggregatePercentComplete** table
A time-series aggregation table tracking the percentage completion of product-related metrics (e.g., sales, fulfillment, or project progress) at a granular level (e.g., by product, year, and month). This table likely supports reporting, forecasting, or performance analysis for product teams.

---

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key to a `Products` table).
- **ProductGuid**: Globally unique identifier (GUID) for the product (alternative primary key, foreign key).
- **Year**: The year of the recorded data (part of the composite primary key).
- **Month**: The month of the recorded data (part of the composite primary key, typically 1–12).

---

## **Columns**
- **Value**: The percentage completion metric for the product in the given year/month (e.g., 0.75 for 75% completion).
- **RowHash**: A cryptographic hash (64-character alphanumeric string) representing the row’s data integrity; used to detect changes in the row’s contents.