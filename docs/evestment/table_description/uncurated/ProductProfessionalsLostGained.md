# **ProductProfessionalsLostGained** table
Tracks quarterly changes in professional staffing (gains and losses) across different roles (e.g., portfolio managers, analysts, traders) for each product, enabling historical trend analysis and workforce planning.

## **Key Columns**
- **ProductId**: Unique identifier for a product (primary key, foreign key linking to the **Products** table).
- **ProductGuid**: Future-proof identifier (planned replacement for **ProductId** in upcoming versions).
- **Month**: Month of the record for which data is recorded (part of the primary key).
- **Year**: Year of the recorded data (combined with **Month** to form a time-series key).

## **Columns**
- **PortfolioMgrsGained**: Number of portfolio managers added to the product in the given quarter.
- **PortfolioMgrsLost**: Number of portfolio managers removed from the product in the given quarter.
- **AnalystsGained**: Number of analysts added to the product in the given quarter.
- **AnalystsLost**: Number of analysts removed from the product in the given quarter.
- **TradersGained**: Number of traders added to the product in the given quarter.
- **TradersLost**: Number of traders removed from the product in the given quarter.
- **MarketingGained**: Number of marketing/client service professionals added to the product in the given quarter.
- **MarketingLost**: Number of marketing/client service professionals removed from the product in the given quarter.
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes in data integrity.