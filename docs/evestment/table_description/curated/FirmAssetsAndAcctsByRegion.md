# **firmassetsandacctsbyregion** table
A regional breakdown of firm-level assets and account counts, aggregated by **firm, currency, domicile, and time period** (quarterly). This table supports regional performance analysis, asset allocation, and account distribution tracking.

---

## **Key Columns**
- **firmid**: Unique identifier for the firm (primary/foreign key).
- **firmguid**: Alternative unique identifier for the firm (primary/foreign key).
- **month**: Month of the record.
- **year**: Year of the record (range: 1995–Present).
- **currencyid**: Currency identifier (primary/foreign key) for base currency and USD (if available).
- **domicile**: Geographic region (e.g., country, region) where the firm operates.

*(Combined, these form a **composite primary key** for unique regional-firm-time-currency records.)*

---

## **Columns**
- **assets**: Total assets (in **millions of the firm’s base currency**) for the specified region.
- **account**: Total number of accounts in the region.