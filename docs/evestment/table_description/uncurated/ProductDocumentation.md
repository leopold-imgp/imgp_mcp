# **ProductDocumentation** table
A table storing detailed documentation about investment products, including third-party service providers, security lending policies, side letters, and compliance information. It tracks time-specific updates (e.g., quarterly) for each product, linking to the **Products** table via `ProductId` (or `ProductGuid` in future versions).

---

## **Key Columns**
- **ProductId**: Primary and foreign key linking to the **Products** table, uniquely identifying a product.
- **ProductGuid**: Future-proof identifier (replacing `ProductId` in upcoming versions).
- **Month**: Part of the composite primary key; valid values are quarter-end months (3, 6, 9, 12).
- **Year**: Part of the composite primary key; records span from 1995 to the present.
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes.

---

## **Columns**
### **Third-Party Service Providers**
- **ThirdPartyAuditor**: Name of the external auditor for the investment management organization.
- **ThirdPartyPrimeBroker**: Name of the external prime broker.
- **ThirdPartyAdministrator**: Name of the external administrator.
- **ThirdPartyCustodian**: Name of the external custodian.
- **ThirdPartyLegalAdvisor**: Name of the external legal advisor.

### **Security & Custody Details**
- **SecurityAssetsHeldName**: Whether client assets are held in the **Fund Name** or **Client Name**.
- **SecurityCustodianTransfer**: Whether the custodian can transfer assets to a sub-custodian (**Yes/No**).
- **SecurityAllowSecuritiesLending**: Whether the fund permits securities lending (**Yes/No**).
- **SecuritySecuritiesLendingParticipating**: If lending is allowed, whether the fund is actively participating (**Yes/No**).
- **SecurityMonitoringResponsible**: Who monitors securities lending (**Individual/Department**).
- **SecurityMonitoringName**: Name of the individual/department responsible for monitoring.
- **SecurityLendingManagedLocation**: Whether monitoring is conducted **Internally/Externally**.
- **SecurityLendingManagedName**: If externally monitored, the name of the responsible organization.
- **SecurityPercentStockLent**: Average percentage of stock being lent (utilization rate).
- **SecurityMonitoringPolicyDetails**: Policy description for monitoring counterparty exposure in lending.
- **SecurityCollateralTermsDetails**: Collateral terms, levels, asset types, and guidelines for lending.
- **SecurityCollateralTermsChanges**: Recent changes (past 12 months) to collateral terms.
- **SecurityCashCollateralAccepted**: Whether cash collateral is accepted (**Yes/No**).
- **SecurityCollateralCurrency**: Currency for cash collateral (linked to `eADataFeedPremium.Currency`).
- **SecurityCashInvestedDetails**: How cash is invested and any losses (realized/accounting) in the last 12 months.
- **SecurityLendingIndemnified**: Whether lending is indemnified (**Indemnified/Un-Indemnified**).
- **SecurityLendingRevenueDetails**: How lending revenue is distributed among manager, agent, and fund/client.

### **Client Agreements & Compliance**
- **InfoSideLetters**: Whether side letters exist with clients (**Yes/No**).
- **InfoSideLettersNumber**: Number of side letters in place.
- **InfoSideLettersDetails**: Description of terms in side letters.
- **InfoMFN**: Whether Most Favored Nation (MFN) agreements exist (**Yes/No**).
- **InfoMFNNumber**: Number of MFN agreements.
- **InfoMFNDetails**: Terms covered by MFN agreements.
- **InfoKeyMan**: Whether key-man clauses exist for executives/professionals (**Yes/No**).
- **InfoKeyManTriggers12Mo**: Whether any key-man clauses were triggered in the last 12 months (**Yes/No**).
- **InfoKeyManTriggerDetails**: Description of triggered key-man clauses.
- **InfoFundMandates**: Whether the fund complied with mandates in the last 12 months (**Yes/No**).
- **InfoFundMandateDetails**: If non-compliance, reasons and details.