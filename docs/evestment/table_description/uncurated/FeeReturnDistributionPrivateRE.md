# **FeeReturnDistributionPrivateRE** table
A historical record of fee structures, capital contributions, and return distributions for **private real estate (RE) products**, tracking quarterly fee calculations, capital bases, and limited partner (LP) fee-related metrics over time.

## **Key Columns**
- **ProductId**: Primary key (PK) and foreign key (FK) linking to the **Products** table, uniquely identifying each private RE product.
- **ProductGuid**: Future-proof identifier (planned replacement for `ProductId`).
- **Month**: Part of the composite primary key, recording the exact month for historical tracking (non-overwriting).
- **Year**: Part of the composite primary key, recording the year for time-series analysis.
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.

## **Columns**
- **InitialBaseFee**: The base fee percentage applied initially to the product.
- **InitialCapitalBase**: The initial capital base (e.g., committed capital) for fee calculations.
- **OtherCapitalBase**: Non-standard or unclassified capital contributions (open-text field).
- **FeeReversionCommitmentPeriod**: The duration (e.g., years) during which fee reversions apply.
- **FeeReversionSliding**: The sliding scale structure for fee reversions (e.g., % reduction over time).
- **FeeScaled**: The adjusted fee after scaling (e.g., performance-based adjustments).
- **AdvisoryFeeOffsets**: Any adjustments or deductions applied to advisory fees.
- **OtherFeatures**: Additional fee-related features (e.g., hurdle rates, catch-ups).
- **LPInvestedCapital**: Total capital invested by limited partners in the product.
- **LPManagementFeesIndividual**: Individual management fees charged to LPs.
- **LPShareOfWriteDowns**: LP’s proportion of write-downs (e.g., losses) in the product.
- **LPManagementFeesPartnership**: Partnership-level management fees allocated to LPs.
- **LPContributedCapital**: Aggregate LP capital contributions (cash/cash equivalents).
- **LPOther**: Additional LP-specific notes or clarifications.
- **FeeDisclosure**: Documentation or disclosures related to fee structures.