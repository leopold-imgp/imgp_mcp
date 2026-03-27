# **Universes** table
A reference table that defines and categorizes distinct investment universes (e.g., asset classes, client-specific portfolios, or thematic strategies) used in analytics, reporting, and portfolio management.

## **Key Columns**
- **UniverseID (PK)**: Primary key; uniquely identifies each universe for linking to other tables (e.g., portfolio allocations, performance reports).

## **Columns**
- **UniverseGuid**: A globally unique identifier (GUID) for the universe, likely used for system-level tracking (e.g., in APIs or external integrations).
- **UniverseName**: Human-readable name of the universe (e.g., "Global Equities," "ESG Fixed Income," or a client-specific label like "Client X – Balanced Portfolio").
- **Sequence**: An arbitrary ordering field used by the system (e.g., eA Analytics) to sort universes for display or processing, ensuring consistent presentation to clients.
- **RowHash**: A cryptographic hash (64-character string) representing the row’s contents; used to detect changes (e.g., if `UniverseName` or other metadata is updated).