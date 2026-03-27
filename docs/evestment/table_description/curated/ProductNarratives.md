# **productnarratives** table

A table storing detailed textual descriptions and disclosures about investment products, including investment strategies, portfolio construction methodologies, fee structures, and regulatory disclosures.

---

## **Key Columns**

* **productid**: Primary and foreign key linking to the `products` table.
* **productguid**: Future-proof identifier to ensure backward compatibility.
  
---

## **Columns**

* **investmentstrategy**: Narrative describing the product’s investment approach and risk management.
* **screeningprocess**: Explanation of ESG or other screening criteria applied to investments.
* **portfolioconstruction**: Details on how the portfolio is built (diversification, sector allocation).
* **buysell**: Description of the product’s trading strategy (active vs. passive, frequency).
* **tradingexecution**: Explanation of how trades are executed (algorithms, market impact).
* **additionalcomments**: Free-text field for supplementary notes.
* **accountturnoverdisclosure**: Explanation of client account turnover rates at the product level.
* **compositedisclosure**: Statement addressing performance returns and methodology.
* **feescheduledisclosure**: Breakdown of fees and calculation methods.
* **glidepathrolldownapproach**: Methodology for adjusting asset allocations over time.
* **retirementstagelandingstrategy**: Explanation of capital preservation as investors approach retirement.
* **flexibilityincustomizingglidepaths**: Details on whether investors can modify their glide path.
* **allocationsrebalancingapproach**: Strategy for maintaining target allocations.