# **ProductThirdPartyDistributionArrangements** table
Tracks third-party distribution arrangements for investment products, including distributors, effective dates, and product identifiers.

## **Key Columns**
- **ProductDistributorsID (PK)**: Primary key uniquely identifying each record in this table.
- **ProductId (FK)**: Foreign key linking to the **Products** table, identifying the product associated with the distribution arrangement.
- **ProductGuid (FK)**: Future-proof identifier (replacing **ProductId** in upcoming versions) linking to the same **Products** table.
- **ProductDocID (FK)**: Foreign key referencing the **eADataFeedPremium.ProductDocumentation** table, likely storing related documentation (e.g., contracts, agreements).
- **Month & Year**: Temporal reference (quarter-end values: 3, 6, 9, 12) for when the arrangement was recorded.

## **Columns**
- **DistributorName**: Name of the third-party organization (e.g., broker-dealer, platform) with which the distribution agreement exists.
- **RowHash**: A 64-character alphanumeric hash summarizing row contents, used for change detection (e.g., in ETL processes).