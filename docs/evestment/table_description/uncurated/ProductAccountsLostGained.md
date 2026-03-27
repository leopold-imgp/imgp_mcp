# **ProductAccountsLostGained** table
Tracks the net changes in accounts and assets for each product over time, segmented by quarterly periods. This table helps monitor product performance by capturing gains and losses in both account count and asset value, enabling trend analysis and risk assessment.

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key linking to the `Products` table).
- **ProductGuid**: Future-proof identifier (planned replacement for `ProductId`).
- **Month**: Month of the record for time-series tracking (part of the primary key).
- **Year**: Year of the recorded data (combined with `Month` for temporal uniqueness).

## **Columns**
- **AccountsLost**: Number of accounts lost during the period.
- **AssetsLost**: Total assets lost during the period.
- **PctLost**: Percentage of accounts/assets lost (likely derived from `AccountsLost`/`AssetsLost`).
- **AccountsGained**: Number of accounts gained during the period.
- **AssetsGained**: Total assets gained during the period.
- **PctGained**: Percentage of accounts/assets gained (likely derived from `AccountsGained`/`AssetsGained`).
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.