# **AssetsUnderManagementProductPrivateRE** table
A table tracking **Assets Under Management (AUM)** for **private real estate (RE) products**, including key metrics like gross/net AUM, account counts, property types, regions, and investment structures. This table supports time-series analysis of private RE performance by product, fund type, and geographic/asset characteristics.

---

## **Key Columns**
- **AssetsUnderManagementID (PK)**: Primary key uniquely identifying each record in this table.
- **ProductId (FK)**: Foreign key linking to a product table (may be replaced by `ProductGuid` in future versions).
- **ProductGuid (FK)**: Future-proof identifier for products (replacing `ProductId`).
- **Month**: Month of the record (valid values: 3, 6, 9, 12, typically quarter-end).
- **Year**: Year of the record (range: 1995–present).
- **FundTypeID (FK)**: Foreign key referencing the fund type (e.g., core, value-add, opportunistic).
- **PropertyTypeID (FK)**: Foreign key for property type (e.g., residential, commercial, industrial).
- **RegionID**: Identifier for the geographic region (linked to `RegionName`).
- **InvestmentStructureID (FK)**: Foreign key for the investment structure (e.g., joint venture, direct ownership).
- **AssetTypeID (FK)**: Foreign key for the asset type (e.g., loans, equity, debt).

---

## **Other Columns**
- **Accounts**: Total number of accounts under management for the product.
- **Gross_AUM**: Aggregate total value of all assets under management (before fees/deductions).
- **Net_AUM**: Net total value of assets under management (after fees/deductions).
- **FundType**: Text description of the fund type (e.g., "Core," "Opportunistic").
- **PropertyType**: Text description of the property type (e.g., "Multifamily," "Office").
- **RegionName**: Name of the geographic region (e.g., "US West," "Europe").
- **InvestmentStructure**: Text description of the investment structure (e.g., "Joint Venture," "Direct Ownership").
- **AssetType**: Text description of the asset type (e.g., "Mezzanine Loans," "Equity").
- **RowHash**: 64-character hash summarizing row contents (used for change detection).