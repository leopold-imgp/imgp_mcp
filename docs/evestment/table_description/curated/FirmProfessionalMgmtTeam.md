# **firmprofessionalmgmtteam** table

A time-series table tracking the composition, experience, and compensation of professional staff within investment firms or product lines. It captures quarterly snapshots (Month: 3, 6, 9, 12) of headcount, experience, and compensation structures.

---

## **Key Columns**

* **firmid**: Primary/Foreign Key – Unique identifier for the firm.
* **firmguid**: Primary/Foreign Key – Alternative unique identifier (GUID).
* **month**: Primary Key – Month for time-series tracking.
* **year**: Primary Key – Year of the record (1995–present).

---

## **Columns**

### **Headcount Metrics**

* **totalemployees**: Total number of employees in the firm (firm-level only).
* **portfoliomgrs**: Number of portfolio managers.
* **researchanalysts**: Number of research analysts.
* **traders**: Number of traders.
* **economists**: Number of economists.
* **clientservice**: Number of client service professionals.
* **marketing**: Number of marketing staff.
* **cfas**: Number of CFA charterholders.
* **mbas**: Number of MBAs.
* **phds**: Number of PhDs.
* **otherstaff**: Number of other professionals.
* **monitoring**: Number of risk portfolio monitors.
* **administration**: Number of administrators.

### **Experience Metrics**

* **portfoliomgrsyresexperience**: Average years of experience for portfolio managers.
* **researchanalystsyrsexperience**: Average years of experience for research analysts.
* **tradersyrsexperience**: Average years of experience for traders.
* **economistsyrsexperience**: Average years of experience for economists.
* **clientserviceyrsexperience**: Average years of experience for client service professionals.
* **marketingyrsexperience**: Average years of experience for marketing staff.
* **otheryrsexperience**: Average years of experience for other professionals.
* **monitoringyrsexperience**: Average years of experience for portfolio monitors.
* **administrationyrsexperience**: Average years of experience for administrators.

### **Compensation & Operational Notes**

* **compensationforpms**: Compensation structure for portfolio managers.
* **compensationforanalysts**: Compensation structure for research analysts.
* **explanationofdepartures**: Text field explaining why professionals left the firm.