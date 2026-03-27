-- 3-year peer comparison table per product for a firm.
--
-- Bug fixes vs PBI source (peer_analysis.sql):
--   Bug 1: adds JOIN to Products + Firm for firmid filter and ProductStatus filter
--   Bug 2: adds P.ProductName and F.FirmID to SELECT
--   Bug 3: adds absolute year label columns (year_y_3, year_y_2, year_y_1, year_ytd)
--
-- AUM: latest month per (year, product) snapshot.
-- Flows: summed per (year, product).
-- Pivoted: one row per product with Y-3, Y-2, Y-1, YTD columns.

WITH products_scope AS (
    SELECT P.ProductID, P.ProductName, F.FirmID
    FROM Products P
    JOIN Firm F ON F.FirmID = P.FirmID
    WHERE F.FirmID = :firm_id
      AND P.ProductStatus = 'Active'
),

aum AS (
    SELECT year, productid, aum
    FROM (
        SELECT
            year,
            productid,
            month,
            aum,
            ROW_NUMBER() OVER (PARTITION BY year, productid ORDER BY month DESC) AS rn
        FROM AssetFlowsProductCalculations
        WHERE FlowsCategory = 'Total'
          AND year BETWEEN EXTRACT(YEAR FROM CURRENT_DATE) - 3 AND EXTRACT(YEAR FROM CURRENT_DATE)
    ) AS ranked
    WHERE rn = 1
),

flows AS (
    SELECT f.ProductID, SUM(f.NetFlows) AS netflow, f.year
    FROM AssetFlowsProductCalculations f
    WHERE f.FlowsCategory = 'Total'
      AND f.year BETWEEN EXTRACT(YEAR FROM CURRENT_DATE) - 3 AND EXTRACT(YEAR FROM CURRENT_DATE)
    GROUP BY f.year, f.ProductID
)

SELECT
    ps.FirmID,
    ps.ProductName AS product_name,
    COALESCE(a.productid, fl.productid) AS product_id,

    -- Absolute year labels
    EXTRACT(YEAR FROM CURRENT_DATE) - 3 AS year_y_3,
    EXTRACT(YEAR FROM CURRENT_DATE) - 2 AS year_y_2,
    EXTRACT(YEAR FROM CURRENT_DATE) - 1 AS year_y_1,
    EXTRACT(YEAR FROM CURRENT_DATE)     AS year_ytd,

    -- AUM columns
    SUM(a.aum)    FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE) - 3) AS aum_y_3,
    SUM(a.aum)    FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE) - 2) AS aum_y_2,
    SUM(a.aum)    FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE) - 1) AS aum_y_1,
    SUM(a.aum)    FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE))     AS aum_ytd,

    -- Net flow columns
    SUM(fl.netflow) FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE) - 3) AS netflow_y_3,
    SUM(fl.netflow) FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE) - 2) AS netflow_y_2,
    SUM(fl.netflow) FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE) - 1) AS netflow_y_1,
    SUM(fl.netflow) FILTER (WHERE COALESCE(a.year, fl.year) = EXTRACT(YEAR FROM CURRENT_DATE))     AS netflow_ytd

FROM aum a
FULL JOIN flows fl ON fl.year = a.year AND fl.productid = a.productid
JOIN products_scope ps ON ps.ProductID = COALESCE(a.productid, fl.productid)

GROUP BY ps.FirmID, ps.ProductName, COALESCE(a.productid, fl.productid)
ORDER BY ps.ProductName
