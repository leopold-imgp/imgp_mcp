# **AssetsUnderManagementFirmPrivateRE** table
A time-series table tracking **Assets Under Management (AUM)** for private real estate (RE) firms, segmented by fund type, property type, region, and investment structure. It provides granular insights into firm-level AUM performance, account counts, and asset classifications at quarterly intervals.

---

## **Key Columns**
- **AssetsUnderManagementID (PK)**: Primary key uniquely identifying each record in this table.
- **FirmID (FK)**: Unique identifier for the firm (links to a broader firm reference table).
- **FirmGuid (FK)**: Globally unique identifier (GUID) for the firm (alternative to `FirmID`).
- **Month**: Month of the record (valid values: **3, 6, 9, 12** for quarter-end reporting).
- **Year**: Year of the record (range: **1995–Present**).
- **FundTypeID (FK)**: Foreign key linking to a fund type classification (e.g., core, value-add, opportunistic).
- **PropertyTypeID (FK)**: Foreign key for property type (e.g., residential, commercial, industrial).
- **InvestmentStructureID (FK)**: Foreign key for investment structure (e.g., joint venture, direct ownership).
- **AssetTypeID (FK)**: Foreign key for asset type (e.g., loans, equity, debt).
- **RowHash**: 64-character hash summarizing row contents (used for change detection).

---

## **Other Columns**
- **NumberOfAccounts**: Total count of accounts managed by the firm for the given period.
- **Gross_AUM**: Aggregate **total** value of all assets under management (before fees/deductions).
- **Net_AUM**: Aggregate **net** value of assets under management (after fees/deductions).
- **FundType**: Text description of the fund type (e.g., "Opportunistic Private Equity").
- **PropertyType**: Text description of the property type (e.g., "Multifamily Residential").
- **RegionID**: Numeric or alphanumeric ID for the geographic region (e.g., "US-West").
- **RegionName**: Full name of the region (e.g., "Western United States").
- **InvestmentStructure**: Text description of the investment structure (e.g., "Limited Partnership").
- **AssetType**: Text description of the asset type (e.g., "Commercial Mortgage Loans").