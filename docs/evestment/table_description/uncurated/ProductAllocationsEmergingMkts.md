# **ProductAllocationsEmergingMkts** table
A time-series table tracking the allocation of financial products (e.g., funds, portfolios) across emerging markets, broken down by sector, country, and currency exposure. It provides granularity on how products are distributed geographically and by asset class, enabling risk assessment, performance analysis, and compliance monitoring.

---

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to the `Products` table, uniquely identifying each product.
- **ProductGuid**: Future-proof identifier (replacing `ProductId` in upcoming versions) for product tracking.
- **Year**: Part of the composite primary key, representing the fiscal year of the allocation data.
- **Month**: Part of the composite primary key, representing the month (e.g., 1–12) for time-series tracking.
- **AllocationSector**: Part of the composite primary key, defining the sector (e.g., equities, fixed income) to which the product is allocated.

---

## **Columns**
- **CountryPercent**: Percentage allocation of the product to a specific country within the emerging markets.
- **CountryShortPercent**: Short exposure (betting against) percentage for a given country.
- **CurrencyPercent**: Percentage allocation of the product to a specific currency (e.g., USD, INR).
- **CurrencyShortPercent**: Short exposure percentage for a given currency.
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes in data integrity or updates.