# **ProductAttributesPrivateRE** table
A table storing detailed attributes of **Private Real Estate (RE) products**, including their structure, investment style, property focus, geographic scope, and operational characteristics. This table is likely used for product classification, risk assessment, and investor due diligence in private real estate funds.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for each product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future-proof identifier (replacing **ProductId** in upcoming versions).
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.

---

## **Columns**
- **FundStructure**: Legal/operational structure of the fund (e.g., *Private REIT, Limited Partnership, Insurance Variable Annuity*).
- **FundStyle**: Investment strategy (e.g., *Core, Opportunistic/Value Added*).
- **PropertyFocus**: Types of properties targeted (e.g., *Apartment Only, Office Only, Raw Land Only*).
- **GeographicFocus**: Regions of investment (e.g., *U.S., Global ex-US, Emerging Markets*).
- **OpenEnd_vs_ClosedEnd**: Fund type (*Open End, Closed End, Separate Account*).
- **TargetFirstClose**: Planned date for the fund’s first capital raise.
- **TargetFinalClose**: Planned date for the fund’s final capital raise.
- **TargetInvtPeriodInYrs**: Expected investment duration in years.
- **LegalLifeofVehicleInYrs**: Legal lifespan of the fund vehicle.
- **FiduciaryDuty**: Whether the fund accepts fiduciary responsibility (*Yes/No*).