# **firmassetsandacctsbymandatetype** table
A time-series table tracking **firm-level assets and account counts** segmented by **mandate type**, currency, and reporting period. It provides granular breakdowns of assets (e.g., separate accounts, commingled funds, mutual funds) and account counts, enabling analysis of asset allocation, client segmentation, and performance trends by mandate type.

---

## **Key Columns**
- **firmid**: Unique identifier for the firm (primary/foreign key).
- **firmguid**: Globally unique identifier (GUID) for the firm (primary/foreign key).
- **month**: Reporting month (part of the primary key).
- **year**: Reporting year (combined with `month` for temporal tracking).
- **currencyid**: Currency code (primary/foreign key) indicating whether assets are reported in the firm’s base currency or USD.
- **mandatetype**: Categorization of the mandate (e.g., discretionary, advisory, custody), used to segment asset/account data.

---

## **Columns**
**totalassets**: Aggregate value of all assets under the firm’s mandate (across all account types).
**separateaccountassets**: Assets held in **separate client accounts** (non-pooled investments).
**commingledfundassets**: Assets in **commingled funds** (pooled investments where multiple clients’ assets are combined).
**mfinstitutionalassets**: Assets in **mutual funds held by institutional clients** (e.g., pension funds, endowments).
**mfretailassets**: Assets in **mutual funds held by retail clients** (e.g., individual investors).
**totalaccounts**: Total number of accounts (all types combined) under the mandate.
**separateaccounts**: Count of **separate client accounts**.
**commingledaccounts**: Number of accounts linked to **commingled fund investments**.
**mfinstitutionalaccounts**: Count of **mutual fund accounts held by institutional clients**.
**mfretailaccounts**: Count of **mutual fund accounts held by retail clients**.