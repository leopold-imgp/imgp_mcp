# **PrincipalCapitalPrivateRE** table
A time-series table tracking private real estate (RE) investment performance, compensation, and allocation details for investment professionals, firms, and products. It captures quarterly data (non-overwritten) to enable historical analysis of carried interest, expected contributions, and compensation structures.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for a private RE product, linking to the `Products` table.
- **ProductGuid** (PK, FK): Future replacement for `ProductId` (GUID-based).
- **PriorPartnership** (PK): Flag indicating prior partnership status (likely boolean).
- **FirmID** (FK): Unique identifier for the firm/organization managing the investment.
- **FirmGuid** (FK): GUID for the firm (alternative to `FirmID`).
- **Month** (PK): Current quarter (3, 6, 9, 12) for data recording (time-series tracking).
- **Year** (PK): Year of data recording (combined with `Month` for temporal analysis).
- **InvestmentProfessionalID** (PK, FK): ID of the investment professional associated with the record.
- **RowHash**: 64-character hash summarizing row contents (used for change detection).

---

## **Columns**
- **IsPrincipal**: Boolean flag indicating if the professional is a principal.
- **ExpectedContribution**: Anticipated capital contribution (likely monetary value).
- **CarryPoints**: Points allocated for carried interest (performance-based compensation).
- **ExpectedFundCompensation**: Projected fund-level compensation (e.g., management fees).
- **ExpectedOtherCompensation**: Additional non-fund compensation (e.g., advisory fees).
- **CarriedInterestCompensation**: Actual carried interest earned (performance-based).
- **AllocatedCarriedInterest**: Carried interest allocated to the professional.
- **AllocatedCarriedInterestDistributed**: Distributed portion of allocated carried interest.
- **AllocatedCarriedInterestVested**: Vested portion of allocated carried interest.