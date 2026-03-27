# **ProductEquitySmartBeta** table
A table storing metadata and characteristics of equity-based **Smart Beta** investment products, which employ alternative weighting methods (e.g., factor-based, fundamental, or low-volatility) to enhance risk-adjusted returns compared to traditional market-cap-weighted indexes.

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for the product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future-proof identifier (replacing **ProductId** in upcoming versions).

## **Columns**
- **MethodologySource**: Describes the transparent, rules-based investment strategy (e.g., non-market-cap weighting, factor tilts).
- **PortfolioWeightingMethod**: Explains how factor tilts are proportioned in the portfolio.
- **RebalancingFrequency**: How often the strategy reweights its portfolio (e.g., quarterly, annually).
- **FactorsUtilized**: The specific styles/factors driving returns (e.g., value, momentum, quality).
- **SmartBetaNarratives**: The firm’s philosophy on integrating Smart Beta into the product.
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.