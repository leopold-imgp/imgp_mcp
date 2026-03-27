# **InvestmentStructuresPrivateRE** table
A reference table defining the different types of private real estate (RE) investment structures used in a portfolio or database. It categorizes how investments are structured (e.g., direct ownership, joint ventures, debt) to support financial modeling, reporting, and compliance.

---

## **Key Columns**
- **InvestmentStructureID** (PK): A unique identifier for each private real estate investment structure type, ensuring distinct records for different structures.

---

## **Columns**
- **InvestmentStructure**: A categorical field indicating the type of private real estate investment structure.
  - **Valid values**:
    - `1 = Direct` (Direct ownership of real estate assets)
    - `2 = Joint Venture` (Partnership-based investment structure)
    - `3 = Operating Company Investment` (Investment via a corporate entity)
    - `4 = Debt` (Lending or debt-based real estate investments)
    - `5 = Other` (Any other structure not covered above)
- **RowHash**: A 64-character alphanumeric hash summarizing the row’s contents, used for detecting changes in the data (e.g., updates or modifications).