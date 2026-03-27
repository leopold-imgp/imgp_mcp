# **FirmAccountsLostGained** table
Tracks the net changes in accounts and assets for firms over time, capturing both losses and gains in a structured, historical format.

## **Key Columns**
- **FirmId**: Unique identifier for the firm (primary key, foreign key).
- **FirmGuid**: Globally unique identifier for the firm (primary key, foreign key).
- **Year**: The year of the recorded data (part of the primary key, non-overwriting historical records).
- **Month**: Recording the month of the recorded data (part of the primary key, non-overwriting historical records).

## **Columns**
- **AccountsLost**: The number of accounts lost during the period.
- **AssetsLost**: The total assets lost during the period.
- **PctLost**: The percentage of accounts lost (as a whole number).
- **AccountsGained**: The number of accounts gained during the period.
- **AssetsGained**: The total assets gained during the period.
- **PctGained**: The percentage of accounts gained (as a whole number).
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.