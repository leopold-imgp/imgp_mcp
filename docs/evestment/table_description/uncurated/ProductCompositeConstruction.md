# **ProductCompositeConstruction** table
A table that defines the construction rules, characteristics, and compliance details of investment product composites (e.g., pooled funds, strategies, or portfolios). It links products to their underlying vehicles (e.g., funds, accounts) and specifies how performance is calculated, audited, and reported.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for the product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future-proof GUID for product identification (replacing `ProductId` in later versions).
- **VehicleId** (PK, FK): Unique identifier for the underlying vehicle (e.g., fund, account), linking to the **ProductVehicles** table.
- **VehicleGuid** (PK, FK): GUID for the vehicle (future-proofing).

---

## **Columns**

### **Composite Structure & Composition**
- **VehicleCategory**: Percentage (%) of total product assets represented by this composite.
- **CompositeIncludes**: Manager-defined vehicle name (e.g., "Global Equity Fund").
- **CompositeDisclosure**: Broad category of the vehicle (e.g., "Equity," "Fixed Income").
- **NumofAccountsinComposite**: Number of accounts included in the composite.

### **Audit & Performance Examination**
- **Vehicle**: Flag indicating whether the composite has undergone a performance examination/audit (`Yes`/`No`).
- **AuditBeginDate**: Start date of the audit (if applicable).
- **AuditEndDate**: End date of the audit (if applicable).
- **CompositeAudit**: Flag for securities lending inclusion (`Yes`/`No`).
- **IncludesSecuritiesLending**: Flag for securities lending in the portfolio (`Yes`/`No`).
- **ExcludesSecuritiesLending**: Flag for excluding securities lending (`Yes`/`No`).
- **IncludesTermination**: Flag for terminated accounts in the composite (`Yes`/`No`).
- **IncludesPriorPerformance**: Flag for prior firm-associated performance (`Yes`/`No`).
- **PriorBegin**: Start date of prior performance (if applicable).
- **PriorEnd**: End date of prior performance (if applicable).
- **IncludesSimulatedResults**: Flag for simulated (non-live) account results (`Yes`/`No`).
- **SimulatedBegin**: Start date of simulated results (if applicable).
- **SimulatedEnd**: End date of simulated results (if applicable).
- **MthsMgdBeforeInclusion**: Minimum months an account must be managed before inclusion.

### **Weighting & Valuation Methodology**
- **WeightingMethodPort**: Portfolio weighting method (`Asset-Weighted`/`Equal-Weighted`).
- **WeightingMethod2**: Accounting method for Fixed Income composites (`Accrual`/`Cash`).
- **EquityAccounting**: Accounting method for Equity composites (`Accrual`/`Cash`).
- **ValuationFrequency**: Frequency of composite valuation (`Daily`/`Monthly`/`Quarterly`).
- **ReturnsCompliantWithStandards**: Flag for compliance with performance standards (`Yes`/`No`).
- **CashlessOrTotalReturns**: Return type (`Cashless`/`Total` returns).

### **Compliance & Verification**
- **ComplianceExternallyVerified**: Flag for external verification (`Yes`/`No`).
- **ComplianceVerificationPeriod**: Period of verification (e.g., "Annual").
- **NameOfVerifier**: Name of the verifying entity (e.g., "MSCI").
- **TypeOfCompliance**: Type of compliance standard (e.g., "GIPS").
- **NatureOfVerification**: Details on verification scope (e.g., "Full audit").
- **AdditionalPerformanceDisclosures**: Extra performance-related notes.

### **Miscellaneous**
- **RowHash**: 64-character hash for row integrity checks (change detection).