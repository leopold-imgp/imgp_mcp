# **ProductSecurityTypes** table
A lookup table that defines the security types (e.g., stocks, bonds, ETFs) associated with financial products. It establishes a relationship between products and their underlying security classifications, enabling filtering, reporting, and risk analysis.

---

## **Key Columns**
- **ProductId**: A unique identifier for each product (likely a numeric or alphanumeric code). Acts as a **primary key (PK)** and **foreign key (FK)** to link to a `Products` table.
- **ProductGuid**: A globally unique identifier (GUID) for the product, serving as an alternative **primary key (PK)** and **foreign key (FK)** for distributed systems or legacy integrations.
- **SecurityType**: The classification of the security (e.g., "Equity," "Fixed Income," "Commodity"). Acts as a **primary key (PK)** and likely links to a `SecurityTypes` reference table.

---

## **Other Columns**
- **RowHash**: A **64-character alphanumeric hash** (e.g., SHA-256) that uniquely identifies the row’s contents. Used for **change detection** (e.g., in ETL processes or incremental updates) to verify if a record has been modified.