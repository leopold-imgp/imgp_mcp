# **TermsAndConditionsPrivateRE** table
A table storing the terms and conditions for private real estate (RE) products, including financial, legal, and operational provisions. It tracks historical versions of these terms by quarter/year, ensuring compliance and transparency in fund documentation.

## **Key Columns**
- **ProductId**: Unique identifier for the product, linking to the `Products` table via a foreign key.
- **ProductGuid**: Future-proof identifier (replacing `ProductId` in upcoming versions).
- **Month**: Quarterly reference (3, 6, 9, 12) for historical tracking (not overwritten).
- **Year**: Year of record, combined with `Month` to form a time-series key.
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.

## **Columns**
**Financial & Capital Terms**
- **MaxCommittedCapital**: Maximum capital investors can commit.
- **MinCommittedCapital**: Minimum capital required for investment.
- **FirstClosingDate**: Earliest date funds can be closed.
- **FinalClosingDate**: Latest date for fund closing.
- **FirstCapitalCallDate**: Date of the first capital call.
- **TermInYears**: Duration of the investment term in years.

**General Partner (GP) & Fee Structure**
- **FormOfGPCapitalCommitment**: Type of GP capital commitment (e.g., cash, equity).
- **AmountOfGPCapitalCommitment**: GP’s committed capital amount.
- **ManagementFees**: Fees charged for fund management.
- **GPCompensation**: GP’s compensation structure.
- **AdditionalExpenses**: Extra costs not covered by management fees.

**Performance & Returns**
- **PreferredReturn**: Minimum return before GP profits (e.g., 8%).
- **CarriedInterest**: GP’s share of profits after preferred return.
- **TreatmentOfFeeIncome**: How management fees are handled in performance calculations.

**Legal & Operational Provisions**
- **LegalStructure**: Legal form of the fund (e.g., LLC, LP).
- **AllocationDistributionPolicy**: Rules for distributing returns.
- **ClawbackFeatures**: Mechanisms to reclaim overpaid carried interest.
- **TerminationProvision**: Conditions for early fund termination.
- **LPSuspensionProvision**: Rules for suspending LP rights.
- **TransferOfGPInterests / TransferOfLPInterests**: Restrictions on transferring ownership.
- **KeyManProvisions**: Protections if key personnel leave.
- **InvestmentLimitations**: Sector/geographic investment restrictions.
- **IndemnificationProvisions**: Liability protections for GPs.
- **CoinvestmentRights**: GP’s right to co-invest alongside LPs.
- **ParallelFunds**: Existence of parallel funds with similar strategies.

**Governance & Compliance**
- **AdvisoryCommittee**: Composition and role of an advisory committee.
- **MeetingRights**: LP rights to attend meetings.
- **Amendments**: Record of past changes to terms.
- **TaxIssues**: Tax-related considerations.
- **OutsideProfessionals**: Use of external advisors (e.g., auditors).
- **NegligenceStandard**: Liability standards for GP negligence.
- **CapitalCommitmentProcedures**: Process for investor capital contributions.