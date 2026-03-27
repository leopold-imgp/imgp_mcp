# **FirmSecondaryOfficeLocation** table
A table storing **secondary, tertiary, and additional office locations** for firms, including their cities, states, and purposes. This table helps track where firms operate beyond their primary headquarters, which can be useful for geographic analysis, regulatory compliance, or operational insights.

---

## **Key Columns**
- **FirmID**: Unique identifier for the firm (primary key).
- **FirmGuid**: Globally unique identifier (GUID) for the firm (primary key).
- **RowHash**: A 64-character hash summarizing row contents, used for change detection.

---

## **Columns**
- **FirmSecondaryCity**: The **secondary city** where the firm operates.
- **FirmSecondaryState**: The **state/province** of the secondary office.
- **FirmSecondaryPurpose**: The **purpose** of the secondary office (e.g., branch, regional HQ, client service center).
- **FirmSecondaryCity2**: The **tertiary city** (second additional location).
- **FirmSecondaryState2**: The **state/province** of the tertiary office.
- **FirmSecondaryPurpose2**: The **purpose** of the tertiary office.
- **FirmSecondaryCity3**: The **fourth additional city** (third extra location).
- **FirmSecondaryState3**: The **state/province** of the fourth office.
- **FirmSecondaryPurpose3**: The **purpose** of the fourth office.
- **FirmSecondaryCity4**: The **fifth additional city** (fourth extra location).
- **FirmSecondaryState4**: The **state/province** of the fifth office.
- **FirmSecondaryPurpose4**: The **purpose** of the fifth office.
- **FirmSecondaryCity5**: The **sixth additional city** (fifth extra location).
- **FirmSecondaryState5**: The **state/province** of the sixth office.
- **FirmSecondaryPurpose5**: The **purpose** of the sixth office.