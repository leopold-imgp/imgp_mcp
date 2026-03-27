# **HedgeStrategyVariations** table
A metadata table tracking whether a given product (e.g., a financial instrument, fund, or strategy) supports hedge strategy variations. This helps in identifying products that can be customized or adjusted for hedging purposes, enabling risk management, compliance checks, or portfolio optimization.

---

## **Key Columns**
- **ProductId**: A unique identifier for the product (likely a primary key or foreign key linking to a `Products` table).
- **ProductGuid**: A globally unique identifier (GUID) for the product, ensuring unambiguous cross-system references.

---

## **Columns**
- **HasHedgeStrategyVariations**: A boolean flag (`true`/`false`) indicating whether the product supports hedge strategy variations (e.g., dynamic hedging, option overlays, or custom risk offsets).
- **RowHash**: A cryptographic hash (64-character alphanumeric string) representing the row’s data fingerprint. Used for change detection (e.g., in ETL pipelines or data validation).