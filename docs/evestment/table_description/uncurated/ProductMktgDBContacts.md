# **ProductMktgDBContacts** table
A junction table linking **products** to their associated **marketing and database contacts**, storing both primary marketing contacts and secondary database contacts for each product. Used for CRM, outreach, and relationship management in product marketing.

---

## **Key Columns**
- **ProductId**: Unique identifier for a product (PK, FK to `Products` table).
- **ProductGuid**: Future-proof GUID alternative to `ProductId` (PK, FK).
- **MarketingContactID**: Unique identifier for a marketing contact (PK, FK to `Person` table).
- **IsPrimary**: Boolean flag (1=Yes, 0=No) indicating if the contact is the primary marketing contact.
- **DatabaseContactID**: Unique identifier for a database contact (PK).
- **RowHash**: 64-character hash summarizing row contents for change detection.

---

## **Columns**
### **Marketing Contact Fields**
- **MktgPrefix**: Honorific prefix (e.g., "Mr.", "Dr.").
- **MktgFirst**: First name of the primary marketing contact.
- **MktgLast**: Last/surname of the primary marketing contact.
- **MktgSuffix**: Suffix (e.g., "Jr.", "PhD").
- **MktgDesignation**: Professional designation (e.g., CFA, CFP).
- **MktgTitle**: Job title (e.g., "Portfolio Manager").
- **MktgPhone**: Primary phone number.
- **MktgPhoneExtension**: Phone extension.
- **MktgEmail**: Email address.
- **MktgAddress1/2**: Street address (line 1 and 2).
- **MktgCity/State/Zip/Country**: Location details.

### **Database Contact Fields**
- **DBPrefix**: Honorific prefix.
- **DBFirst**: First name of the secondary database contact.
- **DBLast**: Last/surname of the secondary database contact.
- **DBSuffix**: Suffix.
- **DBDesignation**: Professional designation (e.g., CPA).
- **DBTitle**: Job title.
- **DBPhone/DBPhoneExtension**: Phone number and extension.
- **DBEmail**: Email address.
- **DBFax**: Fax number.
- **DBAddress1/2**: Street address (line 1 and 2).
- **DBCity/DBState/DBZip/DBCountry**: Location details.