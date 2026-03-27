# **FirmThirdPartyVendorsUtilized** table
Tracks third-party vendors used by a firm for specific services, recorded at a quarterly (monthly) level. This table helps monitor external service dependencies, compliance, and operational risk by documenting vendor relationships over time.

---

## **Key Columns**
- **FirmID**: Unique identifier for the firm (primary/foreign key).
- **FirmGuid**: Alternative unique identifier for the firm (primary/foreign key).
- **Month**: Month of the record (part of the primary key).
- **Year**: Year of the record (1995–present; part of the primary key).
- **OperationsID**: Foreign key linking to `eADataFeedPremium.FirmOperations` (primary key).
- **ProviderName**: Name of the third-party vendor (primary key).
- **ProviderService**: Type of service provided by the vendor (primary key).

---

## **Columns**
- **RowHash**: A 64-character alphanumeric hash summarizing row contents, used for change detection.