# **StrategyTypesPrivateRE** table
A reference table defining the different types of private real estate (RE) investment strategies, used for categorization and reporting in private real estate portfolios.

## **Key Columns**
- **StrategyTypeID**: Primary key (PK) – A unique identifier for each private real estate strategy type.

## **Columns**
- **StrategyType**: Categorical field indicating the type of private real estate strategy.
  - **Valid values**:
    - `1` = **Value Added** (strategies focused on enhancing property value through renovations, repositioning, or operational improvements)
    - `2` = **Opportunistic** (high-risk, high-reward strategies targeting distressed assets or underdeveloped properties)
    - `3` = **Other** (any strategy not fitting the above categories)
- **RowHash**: A 64-character alphanumeric hash used for change detection (e.g., tracking modifications to the row).