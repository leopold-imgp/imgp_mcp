# **ProductAssetsAndAcctsSummary** Table

A summary table tracking **Assets Under Management (AUM)** and **account counts** for individual products, segmented by client type, tax status, and asset structure. It provides quarterly snapshots (Q1-Q4) of financial metrics, enabling performance analysis, client segmentation, and compliance reporting.

---

## **Key Columns**
- **ProductId** (PK, FK): Unique identifier for a product, linking to the **Products** table.
- **ProductGuid** (PK, FK): Future replacement for `ProductId` (planned in upcoming versions).
- **Month** (PK): Quarter identifier (3=Q1, 6=Q2, 9=Q3, 12=Q4).
- **Year** (PK): Four-digit year (e.g., 1995–present).
- **CurrencyId** (PK, FK): Currency code (e.g., USD, EUR) for AUM reporting.

*(Composite primary key: `ProductId/ProductGuid + Month + Year + CurrencyId`.)*

---

## **Columns**

### **Aggregated Asset & Account Totals**
- **TotalTotalAssets**: Sum of all AUM (Corporate, Public Funds, Taft-Hartley, Foundations, Endowments, etc.).
- **TotalTaxableAssets**: AUM for taxable clients (HNWIs, Private, Institutional taxable).
- **TotalTaxExemptAssets**: AUM for tax-exempt clients (retirement plans, nonprofits).
- **TotalInstitutionalAssets**: AUM for Institutional clients (excluding HNWIs/Private).
- **TotalTotalAccounts**: Total number of accounts under management.
- **TotalTaxableAccounts**: Count of taxable accounts.
- **TotalTaxExemptAccounts**: Count of tax-exempt accounts.
- **TotalInstitutionalAccounts**: Count of Institutional accounts.

### **Defined Contribution (DC) Plans**
- **TotalAssetsDefinedContribution**: AUM for DC plans.
- **TaxableAssetsDefinedContribution**: Taxable DC assets.
- **TaxExemptAssetsDefinedContribution**: Tax-exempt DC assets.
- **InstitutionalAssetsDefinedContribution**: DC assets for Institutional clients.
- **TotalAccountsDefinedContribution**: Total DC accounts.
- **TaxableAccountsDefinedContribution**: Taxable DC accounts.
- **TaxExemptAccountsDefinedContribution**: Tax-exempt DC accounts.
- **InstitutionalAccountsDefinedContribution**: DC accounts for Institutional clients.

### **Asset Structure Breakdown**
- **TotalSeparateAccountAssets**: AUM in separate/segregated accounts.
- **TotalComingledFundAssets**: AUM in commingled funds/co-ownership.
- **TotalMFRetailAssets**: AUM in retail mutual funds.
- **TotalMFInstitutionalAssets**: AUM in institutional mutual funds.
- **TotalSeparateAccounts**: Count of separate/segregated accounts.
- **TotalComingledFundAccounts**: Count of commingled fund accounts.
- **TotalMFRetailAccounts**: Count of retail mutual fund accounts.
- **TotalMFInstitutionalAccounts**: Count of institutional mutual fund accounts.

### **Client-Specific Metrics**
- **ExplanationofOtherAssets**: Text field describing "Other Assets" (if applicable).
- **LargestAccountType**: Type of the largest account (e.g., Corporate, HNWI, Foundation).
- **LargestAccountSize**: Size of the largest account (in $Millions, base currency).
- **SecondLargestAccountType/Size**, **ThirdLargestAccountType/Size**, etc.: Top 5 largest accounts by type and size.
- **MedianAccountSize**: Median account size (in $Millions, base currency).

### **Metadata**
- **RowHash**: 64-character hash for row integrity checks (detects changes).