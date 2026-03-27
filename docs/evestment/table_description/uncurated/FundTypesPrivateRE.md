# **FundTypesPrivateRE** table
A reference table defining the different types of private real estate (RE) funds, used for categorization in investment portfolios, reporting, and compliance.

## **Key Columns**
- **FundTypeID** (PK): Unique identifier for each private real estate fund type, ensuring distinct classification.

## **Columns**
- **FundType**: Categorizes private real estate funds into three types:
  - **1 = Discretionary Separate Accounts** (investment decisions made by the fund manager)
  - **2 = Non-Discretionary Separate Accounts** (investment decisions made by the investor)
  - **3 = Commingled Funds** (pooled investments from multiple investors)
- **RowHash**: A 64-character alphanumeric hash used to detect changes in row contents, ensuring data integrity and version control.