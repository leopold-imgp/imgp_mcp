# **ProductVehicles** table
A relational table linking **products** (e.g., investment funds, ETFs, or segregated accounts) to their underlying **vehicles** (e.g., specific fund shares, sub-accounts, or legal entities). It serves as a bridge between high-level product definitions (e.g., in the `Products` table) and granular vehicle attributes (e.g., legal structure, currency, or compliance status). This table is critical for tracking how products are structured, distributed, and regulated across jurisdictions.

---

## **Key Columns**
- **ProductId (PK, FK)**
  Unique identifier for a product, linking to the `Products` table. Ensures referential integrity between product definitions and their associated vehicles.

- **ProductGuid (PK, FK)**
  Future-proof GUID alternative to `ProductId`, planned for adoption in later database versions.

- **VehicleId (PK)**
  Unique identifier for a specific vehicle (e.g., a fund’s share class or sub-account).

- **VehicleGuid (PK)**
  GUID for the vehicle, complementing `VehicleId` for future compatibility.

---
## **Columns**
**VehicleName**
Manager-entered name for the vehicle (e.g., "ABC Fund – Class A Shares"). Must be unique per `ProductId`.

**VehicleCategory**
High-level classification of the vehicle (e.g., "Fund (Pooled/Mutual)," "ETF," or "Separate Account").

**DefaultVehicle**
Boolean flag (`1` = true) indicating the vehicle is the product’s primary/default option. A product must have exactly one default vehicle.

**VehicleIdentifier**
Alpha-numeric security identifier (e.g., ISIN, CUSIP) used for exchange trading or regulatory reporting.

**IdentifierType**
Type of `VehicleIdentifier` (e.g., `1` = ISIN, `2` = CUSIP, `5` = VALOREN).

**CountryRegistration**
Country where the vehicle is legally registered (e.g., "Luxembourg," "United States").

**CurrencyCode**
Base currency for vehicle returns (e.g., "USD," "EUR").

**DefaultReportingMethod**
Default return calculation method (`Net of Fees` or `Gross of Fees`).

**LegalStructure**
Legal entity type of the vehicle (e.g., "Limited Partnership," "Corporation"), often dependent on `CountryRegistration`.

**CapitalStructure**
How capital flows into the vehicle (e.g., `Closed End`, `Open End`, or `N/A`).

**ShareClassCategory**
Target investor type for the vehicle (e.g., `Retail`, `Institutional`, `Both`).

**Contract**
Type of investor contract (e.g., `Contractual`, `Retail`, `Exempt`). Affects regulatory treatment.

**Tenure**
Perpetuity of the vehicle (`Finite`, `Infinite`, or `Not Applicable`).

**OrgStructure**
Relationship to other funds (e.g., `Master Fund`, `Feeder Fund`).

**ShareClass**
Specific share class designation (e.g., `A`, `B`, `H`, `I`).

**VehicleDescription**
Free-text field for additional details (e.g., investment strategy, restrictions).

**UCITSFund**
Boolean (`TRUE`/`FALSE`) indicating compliance with UCITS (Undertakings for Collective Investment in Transferable Securities).

**UCITSLevel**
UCITS compliance level (`I`–`IV`), if applicable.

**ErisaStatus**
ERISA (U.S. retirement plan) eligibility (`ERISA Only`, `Non-ERISA Only`, or `Both`).

**VehicleHedged**
Boolean (`TRUE`/`FALSE`) indicating if the vehicle uses currency hedging.

**Status**
Current operational state (`Active`, `Inactive`, `Closed`).

**InactiveDate**
Date the vehicle was marked inactive (if `Status = Inactive`).

**VehicleInceptionDate**
Launch date of the vehicle.

**PerformanceSeriesInceptionDate**
Date the vehicle’s performance series began (critical for benchmarking).

**RowHash**
64-character hash summarizing row contents, used to detect changes.