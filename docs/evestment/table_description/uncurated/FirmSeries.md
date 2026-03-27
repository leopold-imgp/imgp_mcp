# **FirmSeries** table
A time-series tracking table that stores unique identifiers and metadata for different firm-related data series, likely used for versioning, reconciliation, or change detection in financial or operational datasets.

## **Key Columns**
- **SeriesId**: Primary key component; unique identifier for each data series record.
- **FirmId**: Primary key component; unique identifier for the firm associated with the series.
- **FirmGuid**: Primary key component; globally unique identifier (GUID) for the firm, ensuring cross-system consistency.

## **Columns**
- **SeriesName**: A human-readable name describing the data series (e.g., "AUM Quarterly," "Client Portfolio").
- **RowHash**: A cryptographic hash (64-character alphanumeric string) summarizing the row's contents, used to detect changes in the underlying data.