## **firminvestmentprofessionals** Table

This table serves as a comprehensive repository for investment professionals. It tracks their professional lifecycle—from educational background and industry entry to their current role, ownership stake, and eventual departure details.

---

### **Key Identifiers**

These columns facilitate relational mapping across the database schema.

* **`investmentprofessionalid`**: **Primary Key.** A unique identifier for the professional, also used to link with product-level associations.
* **`firmid`**: **Foreign Key.** Connects the professional to their specific firm.
* **`firmguid`**: A Globally Unique Identifier for the firm, used for cross-system integration.
* **`rowhash`**: A hash value of the row data, typically used for change tracking (SCD) or data integrity checks.

---

### **Professional Profile**

Detailed personal identification and current standing within the industry.

| Category | Columns |
| --- | --- |
| **Name & Title** | `prefix`, `firstname`, `middleinitial`, `lastname`, `suffix`, `title` |
| **Credentials** | `professionaldesignation` (e.g., CFA, CPA) |
| **Experience** | `startfirmyr`, `startindustryyr` |
| **Ownership** | `equityownership` (Boolean), `ownershiprange` (e.g., 11-25%) |

---

### **Employment & Education History**

The table tracks up to three prior professional roles and three educational milestones.

#### **Prior Experience**

* **Firm 1:** `firm1name`, `firm1title`, `firm1startyr`, `firm1endyr`
* **Firm 2:** `firm2name`, `firm2title`, `firm2startyr`, `firm2endyr`
* **Firm 3:** `firm3name`, `firm3title`, `firm3startyr`, `firm3endyr`

#### **Education**

* **School 1:** `school1name`, `school1degree`, `school1endyr`
* **School 2:** `school2name`, `school2degree`, `school2endyr`
* **School 3:** `school3name`, `school3degree`, `school3endyr`

---

### **Status & Location**

Current operational data, including physical office details and departure logistics.

* **Role & Bio:** `primaryrole`, `fullbiography`
* **Lifecycle Status:** * `status`: Current employment state (e.g., 'E', 'A', ...).
* `terminationreason`: Logic for departure (e.g., Resigned, Retired).
* `effectiveterminationdate`: The specific date the professional left the firm.


* **Office Location:** * `officelocationaddress1`, `officelocationaddress2`
* `officelocationcity`, `officelocationstate`, `officelocationzip`, `officelocationcountry`
