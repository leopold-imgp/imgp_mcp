# **ProductFixedIncomeCharacteristics** Table

## **General Description**
This table stores **time-series characteristics of fixed-income products**, including bond portfolios, sovereign debt, corporate debt, and structured products. It tracks key metrics such as **credit quality, duration, yield, portfolio composition, and risk exposures** for each product at a **quarterly level** (Month/Year). The data is used for **portfolio analysis, risk management, performance attribution, and compliance monitoring**.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for the product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future-proof identifier (replacing `ProductId` in upcoming versions).
- **Month** (PK): Quarterly reference (e.g., `3` for Q1, `6` for Q2, `9` for Q3, `12` for Q4).
- **Year** (PK): Year of the recorded data (e.g., `2023`).

*(Note: The combination of `ProductId`, `Month`, and `Year` forms a **composite primary key**, ensuring historical tracking without overwrites.)*

---

## **Columns & Descriptions**

### **1. Portfolio Composition & Credit Quality**
- **NumberOfIssues**: Number of bond issues held in the portfolio.
- **NumberOfCountries**: Number of countries represented in the portfolio.
- **AverageMaturityInYrs**: Average time to maturity for bonds in the portfolio.
- **AverageQualityIssue**: Average credit rating (e.g., `AAA`, `BBB`, `Distressed Debt`).
- **MinimumQualityIssue**: Lowest credit rating in the portfolio.
- **AAA, AA, A, BBB, BB, B, CCC, CC, C, DistressedDebt**: Current allocation (%) to each credit rating tier.
- **AAA_3YrAvg, AA_3YrAvg, ...**: 3-year average allocation for each rating tier.
- **AAA_3YrHigh, AA_3YrHigh, ...**: Highest allocation in the past 3 years for each rating tier.

### **2. Duration & Yield Metrics**
- **WeightedAvgCoupon**: Weighted average coupon rate of bonds in the portfolio.
- **YieldToMaturity (YTM)**: Expected return if held to maturity.
- **YieldToWorst (YTW)**: Lowest possible yield considering call/put options.
- **EffectiveDurationInYrs**: Sensitivity to interest rate changes (modified duration adjusted for convexity).
- **ModifiedDurationInYrs**: Standard duration measure (approximate % price change per 1% rate move).
- **DurationAroundBmk**: Deviation of portfolio duration from a benchmark.
- **CurrentYield**: Annual income yield based on current price.
- **DividendYield**: Yield from dividend-paying securities (if applicable).

### **3. Portfolio Turnover & Liquidity**
- **BalancedAnnualPortfolioTurnover**: % of securities sold/replaced in a year.
- **RangeInPortfolioTurnover**: Turnover range over the last 4 quarters.
- **CurrentCashPosition**: % of portfolio held in cash.
- **AnnualPortfolioTurnover**: Alternative turnover metric (may differ from `BalancedAnnualPortfolioTurnover`).

### **4. Geographic & Sector Allocations**
- **DevelopedMktSovereign, EmergingMktSovereign**: Sovereign debt exposure (non-US).
- **DevelopedMktCorporates, EmergingMktCorporates**: Corporate debt exposure.
- **USGovtAgency, USGovernment, Agencies**: US Treasury and agency debt.
- **MBS_ABS, NonAgencyMBS_US, NonAgencyABS_US**: Mortgage-backed and asset-backed securities.
- **Yankees**: Dollar-denominated debt issued by non-US entities.
- **NonDollar**: Non-USD-denominated bonds.
- **MunicipalsUS, MunicipalsNonUS**: Tax-exempt municipal bonds.
- **PrivatePlacements, Convertibles**: Alternative fixed-income instruments.
- **HighYieldCorporatesUS, HighYieldCorporatesNonUS**: Junk bonds (below investment grade).
- **LeveragedBankLoansUS**: Senior secured loans to highly leveraged firms.

### **5. Risk & Hedging Strategies**
- **HedgingStrategies**: Boolean flags for hedging methods (futures, options, swaps, short-selling).
- **HedgingStrategies_OtherName**: Description of custom hedging strategies.
- **Convexity**: Price sensitivity to interest rate changes (non-linear effect).
- **SpreadDuration**: Sensitivity to credit spread changes.
- **Delta, Gamma, Rho**: Option Greeks (if applicable to structured products).

### **6. Performance & Benchmarking**
- **ValueAddFromDurationMgmt, ValueAddFromYieldCurveMgmt**: Performance contribution from active management.
- **ExcessReturnTypical/High/Low**: Outperformance vs. benchmark (target, max, min).
- **TrackingErrorTypical/High/Low**: Volatility of returns relative to benchmark.
- **ActiveShare**: % of portfolio diverging from benchmark.

### **7. Real Estate & Hybrid Products (if applicable)**
- **InvestmentType**: REIT, REOC, Mortgage REIT, etc.
- **TrailingPE, ForwardPE**: Price-to-earnings ratios.
- **DividendGrowthRate, ROE**: Financial metrics for equity-like fixed-income products.
- **PriceFFO**: Price-to-Funds-From-Operations (for REITs).

### **8. Data & Metadata**
- **Fx_Data_Source**: Source of fixed-income data (Bloomberg, FactSet, etc.).
- **RowHash**: Unique hash for change detection.
- **MethodIndexReplication**: How the portfolio replicates an index (full replication, sampling, etc.).
- **Top10HoldingsPctMktValue**: Concentration in top 10 holdings.

---
### **Notes**
- **"MaxAllowable"** fields indicate **policy limits** (e.g., max % in sovereign debt).
- **3YrAvg/3YrHigh** fields provide **historical context** for trend analysis.
- Some fields (e.g., **Convertibles, PrivatePlacements**) are **product-specific** and may not apply to all fixed-income portfolios.

This table is **critical for fixed-income analysts, portfolio managers, and risk teams** to assess **credit risk, interest rate sensitivity, geographic exposure, and performance attribution**.