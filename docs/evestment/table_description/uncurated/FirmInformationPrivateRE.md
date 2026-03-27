# **FirmInformationPrivateRE** table
A database table containing detailed organizational and operational information about private real estate (RE) firms, including regulatory compliance, governance structures, and key operational attributes.

---

## **Key Columns**
- **FirmID**: Primary key and foreign key linking to other firm-related tables.
- **FirmGuid**: A globally unique identifier (GUID) for the firm, ensuring cross-system consistency.
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.

---

## **Columns**
**BrokerDealer**: Boolean flag indicating whether the firm acts as both a broker and a dealer.
**BrokerDealerYes**: Text field describing the firm’s broker-dealer activities (if applicable).
**QPAM_ERISA**: Boolean flag indicating if the firm qualifies as a **Qualified Professional Asset Manager (QPAM)** under the **Employee Retirement Income Security Act (ERISA)**.
**InceptionDate**: The founding or operational start date of the firm.
**OrgChartPath**: Path to the firm’s organizational chart structure.
**OutOfCompliance**: Boolean flag indicating regulatory or compliance violations.
**OutofComplianceText**: Detailed description of compliance issues (if any).
**RegulatoryAudit**: Boolean flag indicating whether the firm undergoes regulatory audits.
**OtherFeesText**: Text field describing additional fees charged by the firm.
**EthicsWrittenCode**: Boolean flag indicating whether the firm has a formal written code of ethics.
**EthicsConflictOfInterest**: Boolean flag indicating whether the firm has documented conflicts of interest.
**GPRoleOfPrincipals**: Description of the roles of General Partner (GP) principals.
**GPDecisionMakingProcess**: Description of the GP’s decision-making framework.
**GPLitigation**: Boolean flag indicating whether the GP is involved in litigation.
**GPLitigationYesText**: Detailed description of GP-related litigation (if applicable).
**GPHiringPlans**: The GP’s hiring strategy or plans.
**GPGrowthPlans**: The GP’s growth objectives or strategies.