# **UniverseDetails** table
A reference table that defines the relationship between **products** and **universes** (e.g., investment universes, asset classes, or thematic groupings). It helps track which products belong to which universes, enabling filtering, reporting, and analysis across predefined categories.

## **Key Columns**
- **UniverseID** (PK, FK): Unique identifier for a universe, linking to the **Universes** table.
- **ProductId** (PK, FK): Unique identifier for a product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future-proof alternative to `ProductId` (planned for future versions).

## **Columns**
- **RowHash**: A 64-character alphanumeric hash summarizing the row’s contents, used to detect changes in the data.