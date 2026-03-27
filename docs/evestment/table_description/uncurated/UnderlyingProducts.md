# **UnderlyingProducts** table
A reference table that stores information about financial products (e.g., securities, funds, or instruments) linked to firms. It serves as a lookup for identifying and categorizing products associated with a firm, enabling tracking of exposures, risk analysis, and portfolio management.

## **Key Columns**
- **FirmID**: Primary key (PK) and foreign key (FK) linking to the **Firm** table, uniquely identifying the organization.
- **FirmGuid**: Primary key (PK) and foreign key (FK) representing the GUID (Globally Unique Identifier) of the firm, ensuring cross-system consistency.
- **UnderlyingProductName**: Primary key (PK) defining the name of the product (e.g., "Equity Fund - XYZ," "Bond ETF - ABC"). Acts as a human-readable identifier for the product.

## **Columns**
- **RowHash**: A 64-character alphanumeric hash summarizing the row’s contents, used for detecting changes in the record (e.g., updates to product details).