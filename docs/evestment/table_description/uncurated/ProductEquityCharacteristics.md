# **ProductEquityCharacteristics** Table

A detailed table tracking **equity product characteristics** (e.g., holdings, market exposure, performance metrics, and policy constraints) over time. It supports **historical tracking** of equity portfolios (long-only, long-short, REITs, etc.) by storing quarterly snapshots of key attributes like holdings, market cap ranges, valuation ratios, and hedging strategies.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for a product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future replacement for `ProductId` (planned migration).
- **Month** (PK): Current quarter (3, 6, 9, 12) for data recording (time-series tracking).
- **Year** (PK): Year of data recording (combined with `Month` for temporal uniqueness).

---

## **Columns**

### **Holdings & Market Exposure**
- **NumberOfLongHoldings**: Current long equity holdings.
- **NumberOfShortHoldings**: Short positions in long-short portfolios.
- **HistoricalRangeOfLongHoldings**: Range of long holdings over the past 12 months.
- **HistoricalRangeOfShortHoldings**: Range of short positions over the past 12 months.
- **NumberOfCountriesInvestedIn**: Countries in non-US portfolios.
- **Issues**: Number of securities held.
- **CurrentNumberofHoldings**: Current total holdings (duplicate of `NumberOfLongHoldings`?).
- **Top10HoldingsPctMktValue**: Top 10 holdings as a % of market value.

### **Market Cap & Size Breakdown**
- **MicroCap**/**SmallCap**/**SmidCap**/**MidCap**/**MidLargeCap**/**LargeCap**/**MegaCap**: % of portfolio in each market cap range.
- **MicroCapShortSide**/**SmallCapShortSide**/**...**: Same for short-side long-short portfolios.
- **REIT_MicroCap**/**REIT_SmallCap**/**REIT_MidCap**/**REIT_LargeCap**: REIT-specific market cap ranges.
- **WeightedAvgMktCap**/**MedianMktCap**: Average/median market cap (USD).
- **WeightedAvgMktCapShortSide**/**MedianMktCapShortSide**: Same for short-side portfolios.
- **MktCapRangeAtPurchase**/**MktCapRangeAtPurchaseShortSide**: Market cap range at purchase/sale.
- **RangeInMktCapitalization**: Min/max market cap limits for the portfolio.

### **Valuation Metrics**
- **CurrentDvdYield**/**CurrentDvdYieldShortSide**: Current dividend yield (%).
- **CurrentPEratio_12moTrailing**/**CurrentPEratio_12moForward**: Trailing/forward P/E ratios.
- **CurrentPEratio_12moTrailingShortSide**/**CurrentPEratio_12moForwardShortSide**: Same for short-side.
- **CurrentPriceBookRatio**/**CurrentPriceBookRatioShortSide**: Price-to-book ratios.
- **CurrentPriceSales_12moTrailing**/**CurrentPriceSales_12moTrailingShortSide**: Price-to-sales ratios.
- **CurrentPriceCashFlow_12moTrailing**/**CurrentPriceCashFlow_12moTrailingShortSide**: Price-to-cash-flow ratios.
- **REIT_CurrentPriceFFO_12moTrailing**: REIT price-to-FFO ratio.
- **REIT_DebtEquityRatio**: REIT debt-to-equity ratio.
- **REIT_AverageOccupancy**: REIT occupancy rate (%).

### **Performance & Risk**
- **TrackingError3Yr**/**ForecastedTrackingError**: 3-year tracking error (std dev vs. benchmark).
- **TrackingErrorTypical**/**TrackingErrorHigh**/**TrackingErrorLow**: Quarterly tracking error ranges.
- **ExcessReturnTypical**/**ExcessReturnHigh**/**ExcessReturnLow**: Quarterly excess return ranges.
- **AnnualPortfolioTurnover**/**AnnualPortfolioTurnoverShortSide**: Annual turnover (%).
- **HistoricalRangeInPortfolioTurnover**: Historical turnover range.
- **ActiveShare**: % of holdings differing from the benchmark.
- **CurrentYield**/**TrailingPE**/**ForwardPE**: Yield, trailing/forward P/E.
- **ROE**/**DividendGrowthRate**: Return on equity, dividend growth (%).
- **EarningsGrowthLast5Yrs**/**EarningsGrowthNext5Yrs**: Historical/projected earnings growth.
- **REIT_FFOGrowthLast5Yrs**/**REIT_FFOGrowthNext5Yrs**: REIT FFO growth.
- **ReturnOnEquity5Yr**/**ReturnOnEquity5YrShortSide**: 5-year ROE (weighted avg).

### **Hedging & Policy Constraints**
- **ApproachTowardsHedging**: Hedging strategy (Opportunistic, Value Added, Defensive, Not Used).
- **CurrentPctHedgedtoUS$**/**MaxPctHedgedtoUS$**: Current/max hedging exposure (%).
- **PctHedged3YrAverage**/**PctHedged3YrHigh**: 3-year hedging metrics.
- **MaxRegionalGuidelines**/**MaxCountryGuidelines**/**MaxSectorGuidelines**: Policy limits.
- **PolicyMaxIndustryExposure**/**PolicyMaxIndustryExposureShortSide**: Industry exposure limits.
- **PolicyMaxPositionSize**/**PolicyMaxPositionSizeShortSide**: Max position size.
- **PolicyMaxCashPosition**: Max cash position (%).
- **HedgingStrategies**: Binary flags for futures, options, short-selling, swaps, etc.
- **AverageHedgeRatio**: Avg hedge ratio (long-short portfolios).
- **UseOfLeverage**: Avg leverage in long-short portfolios.

### **REIT-Specific & Other Metrics**
- **REIT_PolicyMaxPropertyExposure**/**REIT_PolicyMaxGeographicExposure**: REIT policy limits.
- **PortfolioEquitized**: Is the long-short portfolio equitized? (Yes/No).
- **InstrumentsUsedToEquitize**: SPDRs, futures, options, swaps.
- **IntlSecuritiesUsed**: Are international securities used? (Yes/No).
- **PctInADRs**: % of portfolio in ADRs.
- **EquityDataSource**: Data source (Bloomberg, Compustat, etc.).
- **PortfolioHoldingsTypical**/**CashTypical**: Typical holdings/cash levels.
- **HoldingsInLargestStocks**: % in top 10 stocks.
- **CurrentCashPosition**/**HistoricalRangeInCash**: Cash position (%).
- **SecondaryStyleFocus**: Deep Value, Relative Value, GARP.
- **TermStructure**: Ladder, bullet, barbell, index-relative.
- **PolicyMaxNonIndexMarkets**: Max exposure to non-benchmark markets.
- **SpreadDuration**: Sensitivity to credit spread changes.
- **DividendCoverageRatio**/**PayoutRatio**: Dividend sustainability metrics.
- **PriceFFO**: Price-to-FFO ratio (REITs).
- **YieldToMaturity**/**ModDuration**: Bond-like metrics (unusual for equity).
- **AvgQualIssue**: Average issue quality.

### **Value-Added & Miscellaneous**
- **ValueAddFromConvertibles**/**ValueAddFromOptions**/**ValueAddFromCurrencyMgmt**: Historical value-add sources.
- **CurrentEmergingMktsExposure**/**EmergingMktsMaxAllowable**: Emerging market exposure.
- **Ordshares**: % of non-US securities in ordinary shares.
- **RowHash**: 64-char hash for row integrity checks.