# **ProductPerformanceFeeSchedule** table
A table that defines the fee structures (management and performance-based) for different product types (Separate Accounts, Pooled Funds, Mutual Funds) across a financial institution’s investment products. It includes tiered incentive fees, hurdle rates, highwater marks, and performance measurement parameters.

---

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to the `Products` table, uniquely identifying each product.
- **ProductGuid**: Future-proof identifier (GUID) planned to replace `ProductId` in upcoming versions.
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes in the fee schedule.

---

## **Columns**

### **Separate Account Fees**
- **SepAcctIncentiveFee**: Incentive fee (%) for Separate Account products (decimal format).
- **SepAcctMgmtFee**: Management fee (%) for Separate Account products (decimal format).
- **SepAcctIncrement1**: Threshold percentage for the first tier of outperformance.
- **SepAcctFeePct1**: Fee (%) applied to the first tier of outperformance (decimal format).
- **SepAcctIncrement2**: Threshold percentage for the second tier of outperformance.
- **SepAcctFeePct2**: Fee (%) applied to the second tier of outperformance (decimal format).
- **SepAcctFeePctRemainingAssets**: Fee (%) applied to assets beyond the first two tiers.
- **SepAcctTimePeriod4PerfMeasure**: Time period (in years) for performance measurement.
- **SepAcctRelativeAbsolutePerf**: Performance benchmark type (`Relative Performance` or `Absolute Performance`).
- **SepAcctPerfCalculated**: Whether performance is calculated `Gross of Fees` or `Net of Fees`.
- **SepAcctHurdleRate**: Minimum return threshold (%) before incentive fees apply (decimal format).
- **SepAcctOutperformanceCap**: Maximum cap (%) on outperformance fees (decimal format).
- **SepAcctRollingHighwaterMark**: Highwater mark (%) based on rolling performance.
- **SepAcctSinceInceptionHighwaterMark**: Highwater mark (%) since product inception.

### **Pooled Fund Fees**
- **PFIncentiveFee**: Incentive fee (%) for Pooled Fund products (decimal format).
- **PFMgmtFee**: Management fee (%) for Pooled Fund products (decimal format).
- **PFIncrement1**: Threshold percentage for the first tier of outperformance.
- **PFPctFee1**: Fee (%) applied to the first tier of outperformance (decimal format).
- **PFIncrement2**: Threshold percentage for the second tier of outperformance.
- **PFPctFee2**: Fee (%) applied to the second tier of outperformance (decimal format).
- **PFPctRemainingAssets**: Fee (%) applied to assets beyond the first two tiers.
- **PFTimePeriod4PerfMeasure**: Time period (in years) for performance measurement.
- **PFRelativeAbsolutePerf**: Performance benchmark type (`Relative Performance` or `Absolute Performance`).
- **PFPerfCalculated**: Whether performance is calculated `Gross of Fees` or `Net of Fees`.
- **PFHurdleRate**: Minimum return threshold (%) before incentive fees apply (decimal format).
- **PFOutperformanceCap**: Maximum cap (%) on outperformance fees (decimal format).
- **PFRollingHighwaterMark**: Highwater mark (%) based on rolling performance.
- **PFSinceInceptionHighwaterMark**: Highwater mark (%) since product inception.

### **Mutual Fund Fees**
- **MFIncentiveFee**: Incentive fee (%) for Mutual Fund products (decimal format).
- **MFMgmtFee**: Management fee (%) for Mutual Fund products (decimal format).
- **MFIncrement1**: Threshold percentage for the first tier of outperformance.
- **MFPctFee1**: Fee (%) applied to the first tier of outperformance (decimal format).
- **MFIncrement2**: Threshold percentage for the second tier of outperformance.
- **MFPctFee2**: Fee (%) applied to the second tier of outperformance (decimal format).
- **MFPctRemainingAssets**: Fee (%) applied to assets beyond the first two tiers.
- **MFTimePeriod4PerfMeasure**: Time period (in years) for performance measurement.
- **MFRelativeAbsolutePerf**: Performance benchmark type (`Relative Performance` or `Absolute Performance`).
- **MFPerfCalculated**: Whether performance is calculated `Gross of Fees` or `Net of Fees`.
- **MFHurdleRate**: Minimum return threshold (%) before incentive fees apply (decimal format).
- **MFOutperformanceCap**: Maximum cap (%) on outperformance fees (decimal format).
- **MFRollingHighwaterMark**: Highwater mark (%) based on rolling performance.
- **MFSinceInceptionHighwaterMark**: Highwater mark (%) since product inception.