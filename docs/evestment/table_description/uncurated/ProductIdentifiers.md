# **ProductIdentifiers** table
A reference table that maps different security identifiers (e.g., CUSIP, ISIN, SEDOL) to unique product records, ensuring consistent identification of financial instruments across systems.

## **Key Columns**
- **ProductId**: A unique identifier for each product (primary key, likely linked to a `Products` table).
- **ProductGuid**: A globally unique identifier (GUID) for the product (primary key, alternative to `ProductId`).
- **IdentifierType**: The type of security identifier (e.g., CUSIP, ISIN, SEDOL, RIC) used for the product.
- **Identifier**: The actual security identifier value (e.g., "US1234567890" for a CUSIP).

## **Columns**
- **RowHash**: A 64-character hash (e.g., SHA-256) representing the row’s contents, used for detecting changes in the record.