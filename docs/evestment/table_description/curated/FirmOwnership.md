# **firmownership** table
A table capturing detailed ownership structure information for firms, including ownership percentages by different stakeholders (e.g., employees, parents, private equity, government, minorities, ...), legal structure, and minority ownership status. This table helps analyze corporate governance, diversity in ownership, and control dynamics.

---

## **Key Columns**
- **firmid**: Unique identifier for each firm, serving as the **primary key** to link ownership data to other firm-related tables.
- **year**: Likely a **foreign key or part of a composite key** (if combined with `firmid`) to track ownership changes over time.

---

## **Columns**
### **Ownership Percentages (by Stakeholder)**
- **pctotherownedparent**: Percentage of ownership held by other entities under the parent company.
- **pctemployeeowned**: Percentage of ownership held by employees.
- **numemployeeowned**: Number of employee-owned shares (if applicable).
- **pctparentowned**: Percentage of ownership held by the parent company.
- **pctprivateequityownedparent**: Percentage of ownership held by private equity firms under the parent.
- **pctfirmownedbypublicparent**: Percentage of ownership held by a publicly traded parent company.
- **pctgovernmentownedparent**: Percentage of ownership held by government entities under the parent.
- **pctfamilyownedparent**: Percentage of ownership held by family members under the parent.
- **pctfirmownedbyemployeesparent**: Percentage of ownership held by employees under the parent.
- **pctpubliclyheld**: Percentage of publicly traded shares (if applicable).
- **pctotherownership**: Percentage of ownership from other unspecified sources.
- **pctminorityowned**: Percentage of ownership held by minority stakeholders (e.g., ethnic, gender, or economic minorities, ...).
- **pctafricanamericanowned**: Percentage of ownership held by African American stakeholders.
- **pctasianowned**: Percentage of ownership held by Asian stakeholders.
- **pcthispanicowned**: Percentage of ownership held by Hispanic stakeholders.
- **pctwomenowned**: Percentage of ownership held by women.
- **pctotherminorityowned**: Percentage of ownership held by other minority groups not specified elsewhere.
- **pctjointventureowned**: Percentage of ownership held through joint ventures.
- **pctprivateequityowned**: Percentage of ownership held by private equity firms (directly, not under parent).
- **pctgovernmentowned**: Percentage of ownership held by government entities (directly, not under parent).
- **pctfamilyowned**: Percentage of ownership held by family members (directly, not under parent).

### **Parent & Legal Structure**
- **parentcompanyname**: Name of the parent company (if applicable).
- **legalstructure**: Legal structure of the firm (e.g., LLC, Corporation, Partnership, ...).
- **legalstructureparent**: Legal structure of the parent company (if applicable).

### **Additional Ownership Details**
- **descriptionofotherowners**: Free-text description of other ownership categories not covered by percentage fields.
- **hasminorityownership**: Boolean or categorical flag indicating whether the firm has minority ownership.
- **pendingtransactions**: Information on pending ownership transactions (e.g., acquisitions, divestitures).

---
*Note: Some fields (e.g., `pctotherownedparent`, `year`, ...) lack clear descriptions in the provided data, so interpretations are based on naming conventions and typical ownership analysis use cases.*