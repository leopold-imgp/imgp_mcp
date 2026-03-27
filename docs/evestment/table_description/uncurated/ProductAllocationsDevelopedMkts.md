# **ProductAllocationsDevelopedMkts** table
A time-series table tracking the geographic and currency allocation percentages of financial products in **developed markets**. It provides insights into how product portfolios are distributed across countries, sectors, and currencies, enabling risk assessment, compliance checks, and performance analysis.

---

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key linking to the `Products` table).
- **ProductGuid**: Future-proof identifier (planned replacement for `ProductId`).
- **Year**: Year of the allocation record (part of the composite primary key).
- **Month**: Month of the allocation record (part of the composite primary key).
- **AllocationSector**: Sector to which the product’s allocations are assigned (part of the composite primary key).

---

## **Columns**
- **CountryPercent**: Percentage allocation of the product to a specific country.
- **CountryShortPercent**: Short (negative) percentage allocation for a country (e.g., hedging or underweight positions).
- **CurrencyPercent**: Percentage allocation of the product to a specific currency.
- **CurrencyShortPercent**: Short (negative) percentage allocation for a currency (e.g., hedging or underweight positions).
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes in data integrity.