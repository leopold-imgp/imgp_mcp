# **ProductPerformanceObjective** table
A table that defines performance objectives, benchmarks, and risk targets for financial products (e.g., investment funds, portfolios, or strategies). It links product identifiers to their expected performance metrics, reporting methods, and risk-related targets to evaluate and compare product performance against predefined goals.

---

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to a product table (e.g., `Product` or `Fund`). Identifies the financial product associated with these performance objectives.
- **ProductGuid**: A globally unique identifier (GUID) for the product, ensuring unambiguous reference even if `ProductId` changes or is reused.

---

## **Columns**
**PerformanceObjectiveType**: The type of performance objective (e.g., "Absolute Return," "Benchmark Relative," "Risk-Adjusted Return").
**ReportingMethod**: How performance is measured and reported (e.g., "Monthly," "Quarterly," "Annualized," "Rolling 12-Month").
**PerformanceObjectiveBenchmark**: The benchmark or index against which the product’s performance is compared (e.g., "S&P 500," "Bloomberg Aggregate Bond Index").
**PerformanceObjectivePeriod**: The time horizon for the performance objective (e.g., "1 Year," "3 Years," "5 Years").
**PerformanceTarget**: The explicit performance target (e.g., "10% annualized return," "Outperform benchmark by 2%").
**RiskTarget**: The acceptable or expected level of risk for the product (e.g., "Low," "Medium," "High," or a numerical metric like "Volatility < 10%").
**OutPerformanceTarget**: The target for outperforming the benchmark (e.g., "+3% over the benchmark").
**RiskObjectiveType**: The nature of the risk objective (e.g., "Downside Risk," "Volatility," "Drawdown Control").
**RiskMetric**: The specific risk metric used (e.g., "Standard Deviation," "Value at Risk (VaR)," "Sortino Ratio").
**RiskAdjustedMetric**: A performance metric adjusted for risk (e.g., "Sharpe Ratio," "Information Ratio").
**RiskAdjustedTarget**: The target value for the risk-adjusted metric (e.g., "Sharpe Ratio > 1.5").
**TailoredToTargets**: Boolean or flag indicating whether the strategy can be customized to different benchmarks or targets (e.g., `TRUE`/`FALSE` or "Yes"/"No").
**NoRiskLevelExplain**: A textual explanation if the product lacks a defined risk level (e.g., "Risk not applicable for cash products").
**RowHash**: A cryptographic hash (e.g., SHA-256) of the row’s contents, used for change detection (e.g., to identify updates in ETL pipelines).