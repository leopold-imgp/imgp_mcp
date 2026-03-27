-- BD Summary: latest AUM per active product (strategy).
-- Optional firm filter: pass firm_id (integer) or NULL for universe aggregate.
-- "Latest AUM" = most recent year's AUM for each product (USD only).
--
-- Universe view: limited to top 100 products by AUM.
-- universe_total_aum is computed across ALL qualifying products (before LIMIT)
-- via a CROSS JOIN with the universe_total CTE so Python reads the correct
-- total even after the row limit is applied.
--
-- Response shape per row: { productname, latest_aum, universe_total_aum, last_updated }

WITH
-- Pre-filter to the firm's products when firm_id is provided.
-- NULL firm_id returns all active products (universe view).
firm_products AS (
    SELECT P.ProductID
    FROM Products P
    JOIN Firm F ON F.FirmID = P.FirmID
    WHERE P.productstatus = 'Active'
      AND (:firm_id IS NULL OR F.FirmID = :firm_id)
),

-- Compute last_updated once (was a correlated subquery that re-ran for every
-- result row, doing 3 joins + LOWER() scan across the entire table each time).
last_refresh AS (
    SELECT TO_CHAR(MAX(MAKE_DATE(a2.year, a2.month, 1)), 'YYYY-MM') AS last_updated
    FROM AssetFlowsProductCalculations a2
    JOIN firm_products fp ON fp.ProductID = a2.ProductId
    WHERE a2.FlowsCategory = 'total'
      AND a2.currency ILIKE 'us dollar%'
),

-- Latest AUM row per product — scoped to firm_products so the planner
-- does not full-scan all firms before filtering.
latest_per_product AS (
    SELECT DISTINCT ON (a.ProductId)
        a.ProductId,
        a.year,
        a.month,
        a.aum
    FROM AssetFlowsProductCalculations a
    JOIN firm_products fp ON fp.ProductID = a.ProductId
    WHERE a.FlowsCategory = 'total'
      AND a.currency ILIKE 'us dollar%'
      AND a.aum IS NOT NULL
      AND a.aum > 0
    ORDER BY a.ProductId, a.year DESC, a.month DESC
),

-- Compute total AUM across ALL qualifying products before LIMIT is applied.
-- Single-row CTE; CROSS JOIN adds the value to every result row at zero cost.
universe_total AS (
    SELECT SUM(lpp.aum) AS total_aum
    FROM latest_per_product lpp
    WHERE lpp.aum IS NOT NULL
      AND lpp.aum > 0
)

SELECT
    P.ProductName                        AS productname,
    A.aum                                AS latest_aum,
    lr.last_updated,
    ut.total_aum                         AS universe_total_aum
FROM Products P
JOIN firm_products fp ON fp.ProductID = P.ProductID
JOIN latest_per_product A ON A.ProductId = P.ProductID
CROSS JOIN last_refresh lr
CROSS JOIN universe_total ut
WHERE A.aum IS NOT NULL
  AND A.aum > 0
ORDER BY latest_aum DESC
LIMIT 100
