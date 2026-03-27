# **ProductProfessionalMgmtTeam** table
Tracks the composition, experience, and location of professional management teams (e.g., portfolio managers, analysts, traders) associated with specific investment products or firms over time.

## **Key Columns**
- **ProductId**: Unique identifier for a product (links to the **Products** table via foreign key).
- **ProductGuid**: Future-proof identifier (replacing **ProductId** in upcoming versions).
- **Month**: Month of the record for time-series tracking.
- **Year**: Four-digit year (1995–present) for temporal context.

## **Columns**
### **Team Composition (Counts)**
- **PortfolioMgrs**: Total number of portfolio managers (product/firm-level).
- **ResearchAnalysts**: Total number of research analysts.
- **Traders**: Total number of traders.
- **Economists**: Total number of economists.
- **ClientService**: Total number of client service professionals.
- **Marketing**: Total number of marketing staff.
- **Monitoring**: Total number of CFA charterholders (risk monitors).
- **Administration**: Total number of administrators.
- **CFAs**: Total number of CFA charterholders (note: appears to be redundant with **Monitoring**).
- **MBAs**: Total number of MBAs (note: appears to be redundant with **Administration**).
- **PhDs**: Total number of PhDs.

### **Experience Metrics (Averages)**
- **PortfolioMgrsYrsExperience**: Average years of experience for portfolio managers.
- **ResearchAnalystsYrsExperience**: Average years of experience for research analysts.
- **TradersYrsExperience**: Average years of experience for traders.
- **EconomistsYrsExperience**: Average years of experience for economists.
- **ClientServiceYrsExperience**: Average years of experience for client service professionals.
- **MarketingYrsExperience**: Average years of experience for marketing staff.
- **MonitoringYrsExperience**: Average years of experience for risk monitors.
- **AdministrationYrsExperience**: Average years of experience for administrators.

### **Tenure with Firm (Averages)**
- **PortfolioMgrsYrsWithFirm**: Average years portfolio managers have been with the firm.
- **ResearchAnalystsYrsWithFirm**: Average years research analysts have been with the firm.
- **TradersYrsWithFirm**: Average years traders have been with the firm.
- **EconomistsYrsWithFirm**: Average years economists have been with the firm.
- **ClientServiceYrsWithFirm**: Average years client service professionals have been with the firm.
- **MarketingYrsWithFirm**: Average years marketing staff have been with the firm.
- **MonitoringYrsWithFirm**: Average years risk monitors have been with the firm.
- **AdministrationYrsWithFirm**: Average years administrators have been with the firm.

### **Additional Notes**
- **ExplanationOfDepartures**: Text field explaining why professionals left the firm.
- **City, StateProvince, Country**: Geographic location of the management team.
- **RowHash**: Unique hash for change detection (64-character alphanumeric string).

---
**Note:** Some columns (e.g., **CFAs**, **MBAs**) appear redundant with others (**Monitoring**, **Administration**). Clarification may be needed for consistency.