# **FirmOwners** table
A table tracking ownership percentages of major stakeholders in firms over time, enabling analysis of ownership structure, concentration, and changes in firm governance.

## **Key Columns**
- **FirmId**: Unique identifier for a firm (primary key, foreign key).
- **FirmGuid**: Alternative unique identifier for a firm (primary key, foreign key).
- **Month**: Month of the record.
- **Year**: Year of the record (ranging from 1995 to present).
- **OwnerName**: Name of a major firm owner (part of the primary key).

## **Columns**
- **PercentageOwned**: The percentage of ownership held by the corresponding owner.
- **RowHash**: A 64-character alphanumeric hash summarizing row contents, used for change detection.