# **ProductSecurityTypesLent** table
A table tracking the types of securities (e.g., equities, bonds) that are permitted to be lent out under specific financial products, recorded on a quarterly basis (months 3, 6, 9, 12). This helps institutions manage collateral eligibility, risk exposure, and regulatory compliance for securities lending programs.

---

## **Key Columns**
- **ProductId**: Primary key (PK) identifying a unique product across the database, linking to the **Products** table.
- **Month**: Part of the composite primary key; records only quarter-end values (3, 6, 9, 12).
- **Year**: Part of the composite primary key; tracks the year of the record (e.g., 1995–present).
- **AssetTypesLentName**: Part of the composite primary key; specifies the security type allowed for lending (e.g., *Equities*, *Bonds*, *Other*).
- **ProductAssetTypesLentID**: Unique identifier for each record within this table (likely a surrogate key).

---

## **Other Columns**
- **ProductDocID**: Foreign key linking to **eADataFeedPremium.ProductDocumentation** (likely contains product documentation or legal terms).
- **ProductGuid**: Future-proof identifier (replacing **ProductId** in upcoming versions).
- **RowHash**: A 64-character hash summarizing row contents, used for change detection (e.g., in ETL processes).