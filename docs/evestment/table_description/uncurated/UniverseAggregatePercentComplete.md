# **UniverseAggregatePercentComplete** table
A time-series aggregation table tracking the **percentage completion** of a defined investment universe (e.g., a portfolio, sector, or asset class) at a given point in time. It likely serves as a metric for monitoring progress toward investment goals, benchmarking, or performance attribution.

## **Key Columns**
- **UniverseId**: Unique identifier for the investment universe (e.g., a specific portfolio, sector, or strategy).
- **UniverseGuid**: Globally unique identifier (GUID) for the universe, ensuring cross-system consistency.
- **Year**: The year of the recorded data point (part of the composite primary key).
- **Month**: The month of the recorded data point (part of the composite primary key), enabling time-series analysis.

## **Columns**
- **Value**: The **percentage completion** of the universe (e.g., 85% of the target assets allocated, 90% of the benchmark achieved).
- **RowHash**: A **64-character alphanumeric hash** summarizing the row’s contents, used for detecting changes in data integrity or version control.