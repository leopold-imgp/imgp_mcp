# **PartnershipsPrivateRE** table
A database table tracking private real estate (RE) partnerships, including their metadata, contact details, and key attributes. This table likely serves as a reference for tracking partnerships (e.g., joint ventures, co-investments, or fund structures) involving private real estate assets, along with associated firm and contact information.

---

## **Key Columns**
- **PartnershipID (PK)**: Primary key uniquely identifying each partnership record in this table.
- **FirmID (FK)**: Foreign key linking to a firm/organization in the broader database.
- **FirmGuid (FK)**: Globally unique identifier (GUID) for the firm, ensuring cross-system consistency.

---

## **Columns**
- **PartnershipType**: Categorization of the partnership (e.g., "Joint Venture," "Co-Investment," "Fund Structure").
- **PartnershipYear**: The year the partnership was established or recorded.
- **PartnershipName**: The official or descriptive name of the partnership.
- **ContactName**: Primary contact person (e.g., fund manager or database contact).
- **Title**: Job title of the contact (e.g., "Partner," "Investor Relations").
- **Phone**: Contact phone number (likely formatted as a string).
- **Email**: Contact email address.
- **RowHash**: A 64-character hash (e.g., SHA-256) summarizing row contents for change detection (e.g., data integrity checks or versioning).