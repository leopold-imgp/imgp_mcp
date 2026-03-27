# **PartnershipRolesPrivateRE** table
A table detailing the roles, responsibilities, and governance structures of partners in private real estate (RE) products, including coinvestment policies, advisory approvals, liability steps, and conflict-of-interest documentation.

## **Key Columns**
- **ProductId**: Primary key and foreign key linking to the product in the database.
- **ProductGuid**: Future-proof identifier for products (replacing `ProductId` in upcoming versions).
- **RowHash**: A 64-character hash summarizing row contents, used to detect changes.

## **Columns**
- **GenPartnerCoinvest**: Boolean flag indicating whether the General Partner (GP) coinvests in the product.
- **GenPartnerCoinvestYes**: Detailed description of the GP’s coinvestment participation (if applicable).
- **PrinciplesCoinvesting**: General principles or policies governing coinvestment by partners.
- **AdvisoryFinalApproval**: Boolean flag indicating whether the product requires advisory final approval.
- **AdvisoryMembers**: List or description of advisory board members involved in the product.
- **LiableSteps**: Defines the stages or steps for which each partner is financially or legally liable.
- **ConflictOfInterest**: Boolean flag indicating whether a Conflict of Interest (COI) document is provided.
- **ForCause**: Description of the partnership’s purpose or cause (e.g., sustainability, diversification).