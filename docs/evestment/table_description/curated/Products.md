# **products** table

## **General Description**

The `products` table stores detailed information about investment products offered by firms, including their attributes, investment strategies, and operational characteristics. It serves as a master reference for product metadata, linking to related tables (e.g., `firms`, `productvehicles`, ...) and enabling analysis of product offerings, asset classes, and investment approaches.

---

## **Key Columns**

* **`productid`** (PK): Unique identifier for each product, linking to related child tables.
* **`productguid`** (PK): Future-proof GUID alternative to `productid`.
* **`firmid`** (FK): Links to the `firms` table, identifying the managing firm.
* **`firmguid`** (FK): GUID for the firm (alternative to `firmid`).
* **`currencyid`** (FK): Links to currency metadata (e.g., usd, eur, ...).
* **`mgrdefaultvehicleid`** (FK): Links to the `productvehicles` table for default product vehicles.

---

## **Other Columns**

### **Product Identification & Metadata**

* **`productname`**: Full name of the product.
* **`productabbrev`**: Shortened name.
* **`productstatus`**: Current status (active, inactive, closed, limited availability).
* **`inactivedate`**: Date the product was deactivated (if applicable).
* **`inactivereason`**: Reason for inactivity.
* **`dateproductadded`**: When the product was first added to the database.
* **`productinceptiondate`**: Launch date for client offerings.

### **Investment Characteristics**

* **`assetclass`**: Broad classification (e.g., equity, fixed income, alternatives, ...).
* **`geographicregion`**: Target market (e.g., us, global, eafe, ...).
* **`investmentfocus`**: Specific focus (e.g., emerging markets debt, reits, ...).
* **`portfoliomgmtstrategy`**: Active, passive, or enhanced index.
* **`hedgingapproach`**: Hedged or unhedged.
* **`investmentapproach`**: Fundamental, quantitative, or combined.
* **`screeningapproach`**: Top-down, bottom-up, or combined.
* **`primarydurationemphasis`**: Duration focus (e.g., short, long, core, ...).
* **`primaryfixedincomestyle`**: Style for fixed-income products.
* **`primaryequitycapitalization`**: Market cap focus (e.g., large cap, small cap, ...).
* **`primaryequitystyle`**: Equity style (e.g., value, growth, garp, ...).
* **`secondaryequitystyleemphasis`**: Supplementary style.
* **`derivativeusage`**: Yes/no (whether derivatives are used).
* **`derivativeusageexplanation`**: Details on derivative strategies.
* **`sociallyresponsibleavailable`**: Esg eligibility (yes/no).
* **`socialscreensapplied`**: Types of securities excluded.
* **`socialprocess`**: Description of esg screening methodology.
* **`dedicatedesgproduct`**: Flag for esg-focused products (yes/no).
* **`creditqualityapproach`**: Credit risk methodology (if applicable).
* **`strategyhavesector`**: Sector specialization (yes/no).
* **`equitysubstrategy`**: Industry/sector focus.
* **`productcapacity`**: Capacity designation (capped, uncapped, etc.).
* **`capacity`**: Broad asset class.

### **Operational & Market Details**

* **`mgrdefaultgrossornet`**: Fees structure (gross/net of fees).
* **`mgrdefaultvehicle`**: Default vehicle name.
* **`mgrpreferredbmk`**: Manager’s preferred benchmark.
* **`currencycode`**: 3-letter currency code (e.g., usd, eur, ...).
* **`productmarketfocus`**: Target market (institutional/retail sma).
* **`tradfundstructure`**: Etf identification flag.
* **`professionalcategorizationdisclosure`**: Team roles.

---

Would you like me to generate a combined SQL script to create all these tables with the new lowercase naming convention?