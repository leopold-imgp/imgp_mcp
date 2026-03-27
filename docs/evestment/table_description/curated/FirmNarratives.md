# **firmnarratives** table
A repository of qualitative, descriptive, and policy-related information about firms, including background details, commentary, and regulatory disclosures. This table is likely used for research, compliance, and investor relations purposes, providing unstructured or semi-structured text data that supplements structured firm-level metrics.

---

## **Key Columns**

* **firmid**: Primary and foreign key linking to the firm’s unique identifier in other tables (e.g., financials, holdings, ...).
* **firmguid**: Alternative unique identifier (likely a GUID) for the firm, ensuring cross-database consistency.

---

## **Columns**

* **firmbackground**: Unstructured text describing the firm’s history, mission, or operational focus.
* **firmcommentary**: Long-form qualitative analysis or insights about the firm (e.g., strategic direction, market positioning, ...).
* **commentaryshort**: Concise summary (e.g., a 1–2 sentence overview, ...) of the firm’s key attributes or recent developments.
* **accountturnoverdisclosure**: Text field detailing the firm’s disclosure on account turnover (e.g., trading frequency, compliance with regulatory limits, ...).
* **softdollarpolicy**: Text field indicating whether the firm engages in **soft-dollar arrangements**.
