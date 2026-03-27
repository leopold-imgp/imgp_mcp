# **UniverseAttributes** table
A metadata table that stores attribute-value pairs for different universes (e.g., investment universes, data universes, or logical groupings of entities). It likely serves as a flexible configuration or classification system, allowing dynamic assignment of key-value properties to universes.

## **Key Columns**
- **UniverseId**: A unique identifier for each universe (likely a primary key or foreign key referencing a `Universes` table).
- **UniverseGuid**: A globally unique identifier (GUID) for the universe, ensuring uniqueness across distributed systems.
- **Attribute**: The name of the attribute (e.g., "RiskLevel", "Sector", "DataSource")—acts as a key in a key-value pair.
- **Value**: The corresponding value for the given attribute (e.g., "High", "Technology", "Bloomberg").

## **Columns**
- **RowHash**: A 64-character alphanumeric hash (e.g., SHA-256) representing the row’s contents, used for change detection (e.g., in ETL processes or data validation).