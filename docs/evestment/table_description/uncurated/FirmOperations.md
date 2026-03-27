# **FirmOperations** table
A time-series operational and regulatory compliance tracking table for financial firms, capturing quarterly (end-of-quarter) data on regulatory adherence, internal controls, risk management, and operational systems.

## **Key Columns**
- **FirmID**: Primary/Foreign Key – Unique identifier for the firm across the database.
- **FirmGuid**: Primary/Foreign Key – Alternative unique identifier (likely a GUID) for the firm.
- **Month**: Primary Key – Quarter-end month (valid values: 3, 6, 9, 12).
- **Year**: Primary Key – Year of the record (range: 1995–Present).
- **RowHash**: A 64-character hash summarizing row contents for change detection.

## **Columns**
**Regulatory & Compliance**
- **RegulatoryBreach**: Boolean (Yes/No) – Whether the firm had regulatory breaches in the past 12 months.
- **RegulatoryBreachDetails**: Text – Description of breaches (if applicable).
- **ActionAgainstFirm**: Text – Regulatory actions taken against the firm.
- **ActionAgainstIndividual**: Text – Regulatory actions against individuals within the firm.
- **CompliedMinRegulatoryCapitalReq**: Boolean (Yes/No) – Compliance with minimum capital requirements.

**Internal Controls & Auditing**
- **AuditorReportInternalControls**: Boolean (Yes/No) – Availability of internal auditor reports.
- **AuditorReportName**: Text – Name of the report (if available).
- **AuditorReportCoverage**: Text – Scope of the report.
- **AuditorReportBeginDate**: Date – Start date of the report’s coverage period.
- **AuditorReportEndDate**: Date – End date of the report’s coverage period.

**Operational Systems**
- **OrderMgtSystemName**: Text – Name of the firm’s Order Management System (OMS).
- **OrderMgtSystemVersion**: Text – Current OMS version.
- **OrderMgtSystemChanges**: Text – Recent OMS modifications (past 12 months).
- **OrderMgtSystemPlannedChanges**: Text – Planned OMS changes (next 12 months).

**Risk & Disaster Recovery**
- **DisasterRecoveryPlan**: Boolean (Yes/No) – Existence of a Disaster Recovery Plan.
- **DisasterRecoveryPlanLastTested**: Date – Last test date (if applicable).
- **DisasterRecoveryPlanKeyPoints**: Text – Key components of the DR plan.

**Auditing & Derivatives Risk**
- **AuditingOrganizationName**: Text – Name of the firm’s auditing organization.
- **UseOfDerivativesDescription**: Text – Firm’s derivatives usage policy.
- **HasDerivativesExposuresMgmtDoc**: Boolean (Yes/No) – Existence of a derivatives risk management document.
- **DerivativesExposuresMgmtDocDate**: Date – Document publication date.
- **DerivativesExposuresMgmtDocCompliedWithOverPreviousQuarter**: Boolean (Yes/No) – Compliance with document provisions in the prior quarter.