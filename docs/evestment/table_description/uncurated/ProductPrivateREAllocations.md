# **ProductPrivateREAllocations** table
A time-series table tracking the allocation of private real estate (RE) investments across **property types, geographic regions, and property value segments** for specific products. It provides quarterly snapshots of asset distribution, account counts, and percentage allocations, enabling analysis of portfolio diversification and regional exposure.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for a product, linking to the `Products` table.
- **ProductGuid** (PK, FK): Future-proof identifier (replacing `ProductId` in upcoming versions).
- **Month** (PK): Month of the record for historical tracking.
- **Year** (PK): Year of the recorded data, combined with `Month` for temporal analysis.

---

## **Columns**
### **Property Type Allocations**
- **PropertyType_[Type]Pct**: Percentage of private RE allocations in a specific property type (e.g., `Office`, `Retail`, `Residential`).
- **PropertyType_[Type]Assets**: Total assets allocated to a property type.
- **PropertyType_[Type]Accts**: Total accounts associated with a property type.

### **Geographic Region Allocations**
- **GeoRegion_[Region]Pct**: Percentage of private RE allocations in a geographic region (e.g., `East`, `Europe`, `Non-US`).
- **GeoRegion_[Region]Assets**: Total assets in a geographic region.
- **GeoRegion_[Region]Accts**: Total accounts in a geographic region.

### **Property Value Segment Allocations**
- **PropertyValue_[Range]Pct**: Percentage of private RE allocations in a property value range (e.g., `<5M`, `5-10M`, `>100M`).
- **PropertyValue_[Range]Assets**: Total assets in a value segment.
- **PropertyValue_[Range]Accts**: Total accounts in a value segment.

### **Other**
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.