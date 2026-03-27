# **FirmsFirmTypePrivateRE** table
A lookup table that categorizes firms by their **private real estate (RE)** firm type, linking firm identifiers to their classification in the private real estate asset class.

## **Key Columns**
- **FirmID**: Unique identifier for each firm (primary key, foreign key to a firms table).
- **FirmGuid**: Globally unique identifier (GUID) for the firm (primary key, foreign key to a firms table).
- **FirmTypeID**: Identifier for the firm’s classification as a **private real estate (RE) firm** (primary key, foreign key to a firm types table).

## **Columns**
- **OtherValue**: (Unspecified) May contain additional metadata or flags related to the firm’s classification.
- **RowHash**: A 64-character alphanumeric hash summarizing the row’s contents, used for change detection (e.g., data integrity checks).