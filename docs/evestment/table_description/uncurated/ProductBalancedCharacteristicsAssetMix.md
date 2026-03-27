# **ProductBalancedCharacteristicsAssetMix** table
A time-series table tracking the **asset allocation mix** of investment products (e.g., mutual funds, ETFs) across various asset classes, regions, and sectors. It provides **current weights** and **5-year high/low ranges** for equities, bonds, and other asset types, enabling performance analysis, benchmarking, and portfolio optimization.

---

## **Key Columns**
- **ProductId**: Unique identifier for the investment product (e.g., fund, ETF).
- **ProductGuid**: Globally unique identifier (GUID) for the product, ensuring cross-system consistency.
- **Month**: The month of the recorded data (typically quarter-end or month-end).
- **Year**: The year of the recorded data, combined with `Month` to form a **composite primary key** for time-series tracking.

---

## **Columns**
### **Equities (Current & 5-Year Extremes)**
- **USEquitiesCurrent**: Current weight (%) of US equities in the product.
- **USEquities5YrHigh**: Highest 5-year weight (%) of US equities.
- **USEquities5YrLow**: Lowest 5-year weight (%) of US equities.
- **CanadianEquitiesCurrent**: Current weight (%) of Canadian equities.
- **CanadianEquities5YrHigh/5YrLow**: 5-year high/low for Canadian equities.
- **UKEquitiesCurrent**: Current weight (%) of UK equities.
- **UKEquities5YrHigh/5YrLow**: 5-year high/low for UK equities.
- **ContEuropeanEquitiesCurrent**: Current weight (%) of Continental European equities.
- **ContEuropeanEquities5YrHigh/5YrLow**: 5-year high/low for Continental Europe equities.
- **AustralianEquitiesCurrent**: Current weight (%) of Australian equities.
- **AustralianEquities5YrHigh/5YrLow**: 5-year high/low for Australian equities.
- **JapaneseEquitiesCurrent**: Current weight (%) of Japanese equities.
- **JapaneseEquities5YrHigh/5YrLow**: 5-year high/low for Japanese equities.
- **GlobalEquitiesCurrent**: Current weight (%) of global equities (excluding regional allocations).
- **GlobalEquities5YrHigh/5YrLow**: 5-year high/low for global equities.
- **EAFEEquitiesCurrent**: Current weight (%) of EAFE (Europe, Australasia, Far East) equities.
- **EAFEEquities5YrHigh/5YrLow**: 5-year high/low for EAFE equities.
- **EmergingMktEquitiesCurrent**: Current weight (%) of emerging market equities.
- **EmergingMktEquities5YrHigh/5YrLow**: 5-year high/low for emerging market equities.
- **OtherEquitiesCurrent**: Current weight (%) of other (non-standard) equities.
- **OtherEquities5YrHigh/5YrLow**: 5-year high/low for other equities.

### **Bonds (Current & 5-Year Extremes)**
- **USBondsCurrent**: Current weight (%) of US bonds.
- **USBonds5YrHigh/5YrLow**: 5-year high/low for US bonds.
- **CanadianBondsCurrent**: Current weight (%) of Canadian bonds.
- **CanadianBonds5YrHigh/5YrLow**: 5-year high/low for Canadian bonds.
- **UKBondsCurrent**: Current weight (%) of UK bonds.
- **UKBonds5YrHigh/5YrLow**: 5-year high/low for UK bonds.
- **EurozoneBondsCurrent**: Current weight (%) of Eurozone bonds.
- **EurozoneBonds5YrHigh/5YrLow**: 5-year high/low for Eurozone bonds.
- **AustralianBondsCurrent**: Current weight (%) of Australian bonds.
- **AustralianBonds5YrHigh/5YrLow**: 5-year high/low for Australian bonds.
- **JapaneseBondsCurrent**: Current weight (%) of Japanese bonds.
- **JapaneseBonds5YrHigh/5YrLow**: 5-year high/low for Japanese bonds.
- **GlobalBondsCurrent**: Current weight (%) of global bonds.
- **GlobalBonds5YrHigh/5YrLow**: 5-year high/low for global bonds.
- **EAFEBondsCurrent**: Current weight (%) of EAFE bonds.
- **EAFEBonds5YrHigh/5YrLow**: 5-year high/low for EAFE bonds.
- **EmergingMktBondsCurrent**: Current weight (%) of emerging market bonds.
- **EmergingMktBonds5YrHigh/5YrLow**: 5-year high/low for emerging market bonds.
- **OtherBondsCurrent**: Current weight (%) of other bonds.
- **OtherBonds5YrHigh/5YrLow**: 5-year high/low for other bonds.

### **Other Asset Classes**
- **GlobalREITSCurrent**: Current weight (%) of global real estate investment trusts (REITs).
- **GlobalREITS5YrHigh/5YrLow**: 5-year high/low for global REITs.
- **InfrastructureCurrent**: Current weight (%) of infrastructure assets.
- **Infrastructure5YrHigh/5YrLow**: 5-year high/low for infrastructure.
- **DigitalCurrent**: Current weight (%) of digital assets (e.g., tech, crypto).
- **Digital5YrHigh/5YrLow**: 5-year high/low for digital assets.
- **CurrencyTradingCurrent**: Current weight (%) of currency trading (forex).
- **CurrencyTrading5YrHigh/5YrLow**: 5-year high/low for currency trading.

### **Portfolio Metrics**
- **SpreadDuration**: Weighted average duration of the portfolio’s credit spread sensitivity (risk measure).
- **RowHash**: A **64-character hash** summarizing row contents, used for **change detection** (e.g., identifying updates in the dataset).