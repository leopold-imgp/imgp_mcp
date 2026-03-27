# **ClientRelationsPrivateRE** table
A relational table tracking private real estate (RE) client relationships, including firm details, product allocations, and reporting methodologies. It captures quarterly snapshots of firm status, allocation constraints, and reporting practices.

---

## **Key Columns**
- **ProductId**: Primary/Foreign Key – Unique identifier for a product (links to the **Products** table).
- **ProductGuid**: Future-proof GUID alternative to **ProductId** (not yet in use).
- **FirmID**: Foreign Key – Unique identifier for the firm (links to an **Organizations** or **Firms** table).
- **FirmGuid**: GUID for the firm (alternative to **FirmID**).
- **Month**: Primary Key – Quarter-end month (valid values: **3, 6, 9, 12**).
- **Year**: Primary Key – Year of the record (range: **1995–Present**).

---

## **Columns**
- **FirmTerminated**: Boolean (1/0) – Indicates if the firm was terminated in the past 5 years.
- **FirmTerminatedYes**: Text – Explanation if **FirmTerminated = 1**.
- **AllocationDescription**: Text – Details on the firm’s current investment allocations and their impact on new commitments.
- **LimitationsDescription**: Text – Constraints on the firm’s ability to accept new allocations.
- **FinancialReportingDescription**: Text – Methodology used for financial reporting.
- **ClientReportingDescription**: Text – Description of the client reporting system.
- **RowHash**: 64-character hash – Used to detect changes in row contents.