# **FirmRegulatoryInfo** table
A table storing regulatory information for firms, including details about their governing bodies, registration status, and regulatory oversight history. This table helps track compliance, regulatory relationships, and historical regulatory interactions for investment management organizations.

---

## **Key Columns**
- **RegOrgID**: Part of a composite primary key (`RegOrgID + OperationsID`) that uniquely identifies a regulatory relationship for a firm.
- **OperationsID**: Foreign key linking to `eADataFeedPremium.FirmOperations`; part of the composite primary key.
- **FirmID**: Unique identifier for a firm across the database.
- **FirmGuid**: Alternative unique identifier for a firm (likely a GUID).
- **Month**: Part of the composite primary key; indicates the month of the regulatory record.
- **Year**: Part of the composite primary key; indicates the year of the regulatory record (ranging from 1995 to present).

---

## **Columns**
- **RegulatingOrganizationName**: Name of the regulatory body (e.g., SEC, FCA, BaFin) overseeing the firm.
- **RegistrationNumber**: Official registration identifier assigned by the regulatory authority.
- **RegistrationDate**: Date when the firm was officially registered with the regulatory body.
- **LastVisitDate**: Most recent date when the regulatory agency conducted an inspection or audit.
- **LastVisitScope**: Description of the scope or focus of the last regulatory visit (e.g., compliance review, risk assessment).
- **RowHash**: A 64-character hash used to detect changes in the row’s data (for versioning or integrity checks).