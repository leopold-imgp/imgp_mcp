# **FirmTypesPrivateRE** table
A reference table classifying different types of private real estate (RE) firms, used for categorization in financial or operational datasets.

## **Key Columns**
- **FirmTypeID** (PK): Unique identifier for each private real estate firm type.

## **Columns**
- **FirmType**: Categorical field defining the type of private real estate firm, with valid values:
  - `1` = Broker
  - `2` = Broker Affiliate
  - `3` = Joint Venture
  - `4` = Limited Partnership
  - `5` = Insurance Company
  - `6` = Insurance Company Affiliate
  - `7` = Independent Investment Advisor
  - `8` = Bank/Trust Co.
  - `9` = Bank Affiliate
  - `10` = Merchant Bank Affiliate
  - `11` = Investment Bank Affiliate
  - `12` = Group Trust
  - `13` = Private REIT
  - `14` = Other
- **RowHash**: A 64-character alphanumeric hash summarizing row contents, used for change detection.