# **FirmGIPSCompliance** table
A compliance tracking table that records whether firms adhere to **Global Investment Performance Standards (GIPS)** and other regulatory requirements, including insurance coverage, litigation status, and adherence to professional conduct standards.

---

## **Key Columns**
- **FirmID**: Primary key (PK) and foreign key (FK) linking to the firm’s unique identifier in the database.
- **FirmGuid**: Alternative unique identifier (PK, FK) for the firm, ensuring cross-referencing consistency.

---

## **Columns**
- **FirmGIPSCompliant**: Boolean (Yes/No) indicating whether the firm’s composites are GIPS-compliant.
- **DateOfCompliance**: Date (mm/dd/yyyy) when the firm achieved GIPS compliance.
- **PerformanceAudited**: Boolean (Yes/No) indicating if performance was audited by a third party.
- **AttestationFirm**: Name of the external auditor responsible for performance verification.
- **GIPSExplanation**: Text field explaining non-compliance with GIPS (if applicable).
- **EandOInsurance**: Boolean (Yes/No) indicating if the firm has Errors & Omissions (E&O) insurance.
- **EandOInsuranceAmt**: Dollar amount of E&O insurance coverage.
- **FiduciaryLiabilityInsurance**: Boolean (Yes/No) indicating if the firm has fiduciary liability insurance.
- **FiduciaryInsuranceAmt**: Dollar amount of fiduciary liability insurance coverage.
- **FirmBonded**: Boolean (Yes/No) indicating if the firm is bonded with a qualified agency.
- **FirmBondedAmt**: Dollar amount of bonding coverage.
- **PendingLitigation**: Boolean (Yes/No) indicating if the firm faces pending litigation.
- **PendingLitigationDisclosure**: Text explanation of pending legal issues.
- **ClaimsLast5yrs**: Text summary of legal claims against the firm in the past five years.
- **CodeOfCompliance**: Boolean (Yes/No) indicating adherence to the CFA Institute’s Asset Manager Code of Professional Conduct.
- **SoftDollarStandards**: Boolean (Yes/No) indicating compliance with CFA’s soft dollar standards.
- **SarbanesOxleyAct**: Boolean (Yes/No) indicating support for the Sarbanes-Oxley Act of 2002.
- **SoftDollarsUsed**: Boolean (Yes/No) indicating if the firm uses soft dollars for external services.
- **UNBackedPRISigned**: Boolean (Yes/No) indicating if the firm has signed the UN-backed Principles for Responsible Investment.
- **FAISFSPRegistrationNumber**: Firm’s FAIS (Financial Advisory and Intermediary Services) FSP registration number.
- **ComplianceHandledInternally**: Boolean (1=Yes, 0=No) indicating if compliance is managed internally.
- **FAISComplianceOfficer**: Name of the internal FAIS compliance officer (if applicable).
- **IndependentComplianceService**: Name of an external compliance service (if applicable).
- **RowHash**: 64-character hash summarizing row contents for change detection.