# **Firm** table
A master reference table storing core organizational and contact details for investment management firms, including legal names, addresses, contact information, and operational metadata.

## **Key Columns**
- **FirmID**: Primary key (unique identifier for each firm across the database).
- **FirmGuid**: Alternative primary key (likely a GUID for external system integration).
- **CurrencyID**: Foreign key linking to a **Currency** table, defining the firm’s base reporting currency.

## **Columns**
### **Firm Identification & Classification**
- **FirmTypeCode**: Categorical code (e.g., hedge fund, asset manager) for the firm’s type.
- **FirmTypeName**: Human-readable description of the firm’s type (e.g., "Hedge Fund").
- **FirmShort**: Abbreviated name (≤20 chars) for quick reference.
- **FirmLegal**: Full legal name of the investment management organization.
- **FirmYearFounded**: Year the firm was established.

### **Firm Location & Contact**
- **FirmAddress1/2**: Primary address lines.
- **FirmCity/State/Zip/Country**: Geographical details of the firm’s headquarters.
- **FirmWebsite**: Official website URL.
- **FirmPhone/Fax**: Contact numbers (formatted as `###.###.####`).

### **Regulatory & Operational Status**
- **FirmRegisteredInvestmentAdvisor**: Boolean (`TRUE`/`FALSE`) indicating SEC/regulatory registration.
- **FirmStatus**: Active/Inactive status (`'Active'`, `'Inactive'`).
- **FirmInsertionDate**: Timestamp of when the firm was added to the database.

### **Contact Persons (Marketing & Database)**
*(Two parallel sets of fields for two distinct contacts: Marketing and Database)*
- **MarketingPrefix/First/Middle/Last/Suffix**: Name components (e.g., "Mr.", "John", "Doe").
- **MarketingDesignation**: Professional titles (e.g., "CFP").
- **MarketingAddress1/2/City/State/Zip/Country**: Physical address.
- **MarketingPhone/Email/Title**: Contact details.
- **DatabasePrefix/First/Middle/Last/Suffix**: Same structure for a secondary contact (e.g., IT/database admin).
- **DatabaseDesignation/Address1/2/City/State/Zip/Country/Phone/Email/Title**: Mirror fields for the database contact.

### **Metadata & Integrity**
- **RowHash**: 64-character hash summarizing row contents (used for change detection).