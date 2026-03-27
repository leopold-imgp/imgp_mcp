# **ProductCompositeDispersion** table
A table that tracks **dispersion metrics** (e.g., highest, median, lowest returns) for individual accounts within a **composite product** (a pooled investment structure). It provides insights into performance variability across accounts, helping assess risk and consistency.

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key linking to the **Products** table).
- **ProductGuid**: Future-proof GUID replacement for **ProductId** (primary key, foreign key).
- **Year**: Year of the record (primary key, used for time-based filtering).
- **VehicleID**: Unique identifier for the investment vehicle (primary key, foreign key linking to **ProductVehicles**).
- **VehicleGuid**: GUID for the vehicle (primary key, foreign key).
- **GrossOrNet**: Flag indicating whether returns are **gross of fees** or **net of fees** (primary key).

## **Columns**
- **VehicleCategory**: Broad classification of the investment vehicle (e.g., equity, fixed income).
- **Vehicle**: Name of the specific investment vehicle.
- **HighestReturn**: Highest individual account return in the composite (decimal, e.g., 0.10 = 10%).
- **MedianReturn**: Median individual account return in the composite (decimal).
- **LowestReturn**: Lowest individual account return in the composite (decimal).
- **RowHash**: 64-character hash summarizing row contents (used for change detection).