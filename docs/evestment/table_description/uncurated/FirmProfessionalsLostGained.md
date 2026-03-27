# **FirmProfessionalsLostGained** table
Tracks quarterly changes in key professional roles (e.g., portfolio managers, analysts, traders, marketing) for firms, enabling analysis of talent turnover trends over time.

## **Key Columns**
- **FirmID**: Unique identifier for the firm (primary/foreign key).
- **FirmGuid**: Alternative unique identifier for the firm (primary/foreign key).
- **Month**: Month for time-series tracking (part of the primary key).
- **Year**: Year of the recorded data (combined with `Month` for temporal granularity).

## **Columns**
- **PortfolioMgrsGained**: Number of portfolio managers hired in the quarter.
- **PortfolioMgrsLost**: Number of portfolio managers who left in the quarter.
- **AnalystsGained**: Number of analysts hired in the quarter.
- **AnalystsLost**: Number of analysts who left in the quarter.
- **TradersGained**: Number of traders hired in the quarter.
- **TradersLost**: Number of traders who left in the quarter.
- **MarketingGained**: Number of marketing/client service professionals hired in the quarter.
- **MarketingLost**: Number of marketing/client service professionals who left in the quarter.
- **RowHash**: A 64-character hash summarizing row contents for change detection.