# **ProductInvestmentProfessionals** table
A junction table linking **products** to **investment professionals**, tracking their roles (e.g., lead status), employment status, and tenure on specific products. This table helps analyze team composition, succession planning, and product ownership over time.

---

## **Key Columns**
- **ProductId (PK, FK)**
  Unique identifier for a product (links to the **Products** table). Acts as a primary key in this table.

- **ProductGuid (PK, FK)**
  Future-proof GUID-based identifier for products (replacing **ProductId** in upcoming versions).

- **InvestmentProfessionalId (PK, FK)**
  Unique identifier for an investment professional (links to the **FirmInvestmentProfessionals** table). Acts as a primary key in this table.

*(Note: The combination of **ProductId** + **InvestmentProfessionalId** forms a **composite primary key**.)*

---

## **Columns**
- **Primary**
  Boolean flag indicating whether the investment professional is the **lead (primary) contact** for the product.

- **KPStatus**
  Employment status of the investment professional on the product:
  - **A** = Active (still associated with the product)
  - **D** = Disabled (no longer with the firm or product)

- **KPBeginDate**
  The start date when the investment professional began working on the product.

- **KPEndDate**
  The end date when the investment professional ceased working on the product (if applicable; `NULL` if still active).

- **RowHash**
  A **64-character alphanumeric hash** summarizing the row’s contents, used for **change detection** (e.g., tracking updates in ETL pipelines).