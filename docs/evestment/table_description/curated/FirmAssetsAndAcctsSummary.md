# **firmassetsandacctssummary** table

A summary table aggregating **firm-level asset and account data** by month and year, segmented by asset type (taxable, tax-exempt, institutional, defined contribution, etc.), currency, and account characteristics. This table is likely used for **portfolio analysis, regulatory reporting, performance tracking, and strategic decision-making** at the firm level.

---

## **Key Columns**
- **firmid**: Unique identifier for the firm (primary key, foreign key).
- **firmguid**: Globally unique identifier (GUID) for the firm (primary key, foreign key).
- **month**: Month of the recorded data (part of the primary key).
- **year**: Year of the recorded data (part of the primary key, combined with `month` for time-series analysis).
- **currencyid**: Currency identifier (primary key, foreign key) indicating whether AUM is reported in the firm’s base currency or USD.

---

## **Columns**

### **Asset & Account Aggregates**
- **totaltotalassets**: Total assets under management (AUM) for all accounts.
- **totaltaxableassets**: Total taxable assets.
- **totaltaxexemptassets**: Total tax-exempt assets.
- **totalinstitutionalassets**: Total institutional assets.
- **totalassetsdefinedcontribution**: Total assets in defined contribution accounts.
- **taxableassetsdefinedcontribution**: Taxable assets in defined contribution accounts.
- **taxexemptassetsdefinedcontribution**: Tax-exempt assets in defined contribution accounts.
- **institutionalassetsdefinedcontribution**: Institutional assets in defined contribution accounts.
- **totalmandateassets**: Total assets under mandate management.
- **totalseparateaccountassets**: Total assets in separate accounts.
- **totalcommingledfundassets**: Total assets in commingled funds.
- **totalmfretailassets**: Total mutual fund retail assets.
- **totalmfinstitutionalassets**: Total mutual fund institutional assets.

### **Account Counts**
- **totaltotalaccounts**: Total number of accounts.
- **totaltaxableaccounts**: Total taxable accounts.
- **totaltaxexemptaccounts**: Total tax-exempt accounts.
- **totalinstitutionalaccounts**: Total institutional accounts.
- **totalaccountsdefinedcontribution**: Total defined contribution accounts.
- **taxableaccountsdefinedcontribution**: Taxable defined contribution accounts.
- **taxexemptaccountsdefinedcontribution**: Tax-exempt defined contribution accounts.
- **institutionalaccountsdefinedcontribution**: Institutional defined contribution accounts.
- **totalmandateaccounts**: Total mandate accounts.
- **totalseparateaccounts**: Total separate accounts.
- **totalcommingledfundaccounts**: Total commingled fund accounts.
- **totalmfretailaccounts**: Total mutual fund retail accounts.
- **totalmfinstitutionalaccounts**: Total mutual fund institutional accounts.

### **Account Size & Distribution**
- **largestaccounttype**: Type of the largest account (e.g., "Retail," "Institutional").
- **largestaccountsize**: Size of the largest account.
- **secondlargestaccounttype**: Type of the second-largest account.
- **secondlargestaccountsize**: Size of the second-largest account.
- **thirdlargestaccounttype**: Type of the third-largest account.
- **thirdlargestaccountsize**: Size of the third-largest account.
- **fourthlargestaccounttype**: Type of the fourth-largest account.
- **fourthlargestaccountsize**: Size of the fourth-largest account.
- **fifthlargestaccounttype**: Type of the fifth-largest account.
- **fifthlargestaccountsize**: Size of the fifth-largest account.
- **medianaccountsize**: Median account size across all accounts.

### **Miscellaneous**
- **explanationofotherassets**: Description of "other assets" not categorized elsewhere.
- **explanationofothermandateassets**: Explanation of "other mandate assets."
- **explanationofotherglobalassetscategory**: Explanation of "other global assets."
- **totalnumberofproducts**: Total number of distinct financial products managed.