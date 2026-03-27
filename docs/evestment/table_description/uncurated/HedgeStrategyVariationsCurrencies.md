# **HedgeStrategyVariationsCurrencies** table
A lookup table that maps **hedge strategy variations** (e.g., currency-hedged vs. unhedged exposures) to specific financial products. It enables tracking of how different products handle currency risk, supporting portfolio analysis, risk management, and compliance reporting.

## **Key Columns**
- **ProductId**: Primary/Foreign Key – Unique identifier for a financial product (e.g., fund, strategy, or security) that supports hedge strategy variations.
- **ProductGuid**: Primary/Foreign Key – A globally unique identifier (GUID) for the product, ensuring cross-system consistency.
- **CurrencyCode**: Primary Key – A standardized 3-letter currency code (e.g., "USD", "EUR", "JPY") defining the currency context for the hedge strategy variation.

## **Columns**
- **RowHash**: A cryptographic hash (64-character alphanumeric string) representing the row’s data fingerprint. Used to detect changes in the record (e.g., for ETL validation or audit purposes).