# **PropertyTypesPrivateRE** table
A reference table that categorizes different types of private real estate (RE) properties, used for classification, reporting, and analysis in real estate portfolios.

## **Key Columns**
- **PropertyTypeID** (PK, FK): A unique numeric identifier for each private real estate property type, ensuring consistency in referencing across related tables.

## **Columns**
- **PropertyType**: A categorical field defining the type of private real estate property, with valid values:
  - `1` = Office
  - `2` = Retail
  - `3` = Industrial
  - `4` = Hotels
  - `5` = For Sale Residential
  - `6` = Apartments
  - `7` = Unimproved Land
  - `8` = Agriculture
  - `9` = Timber
  - `10` = Other
- **RowHash**: A 64-character alphanumeric hash used to detect changes in row contents, ensuring data integrity and version control.