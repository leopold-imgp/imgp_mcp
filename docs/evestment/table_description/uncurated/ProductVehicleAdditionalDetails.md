# **ProductVehicleAdditionalDetails** table
A table storing supplementary details about investment products (e.g., funds, ETFs) and their associated vehicles (e.g., share classes, sub-funds). It provides operational, tax, and valuation-specific information that is not captured in the core `Products` or `ProductVehicles` tables.

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to the `Products` table, uniquely identifying the product.
- **ProductGuid**: Future-proof identifier (replacing `ProductId` in upcoming versions).
- **VehicleId**: Primary key and foreign key linking to the `ProductVehicles` table, uniquely identifying the vehicle (e.g., share class).
- **VehicleGuid**: Future-proof identifier (replacing `VehicleId` in upcoming versions).
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes.

## **Columns**
**FundPlatformDetails**: Description of fund availability through third-party platforms or distributors.
**FundFinancialYE**: Financial year-end month (e.g., "January") for the fund.
**ValuationFrequency**: How often the fund is valued (e.g., Daily, Monthly, Quarterly).
**ValuationDetails**: Additional context on valuation timing and unit pricing.
**RedemptionPolicy**: Rules governing withdrawals, including restrictions or fees.
**IsSameDayTransact**: Whether same-day transactions are allowed if a notice is given early (Yes/No).
**TransactDeadline**: Timeframe for submitting redemption/purchase notices.
**DeadlinePriceDetails**: Explanation of pricing used for transactions near deadlines.
**PurchaseProcedures**: Special handling for large purchases or redemptions.
**IncomeTaxProvisionPolicy**: Whether tax liabilities are distributed with significant redemptions.
**HasDividend**: Whether the fund pays distributions (Yes/No).
**ReinvestmentDetails**: Availability of automatic dividend reinvestment options.