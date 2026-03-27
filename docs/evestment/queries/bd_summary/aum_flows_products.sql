-- BD Tab 2: product-level AUM + annual flows for a specific firm.
-- All values in millions USD.
-- prev_aum = previous calendar year AUM (same product), for % net flow calculation.
--
-- :firm_id  INTEGER  eVestment FirmID (required; no NULL / universe mode)

WITH firm_products AS (
    SELECT P.ProductID, P.ProductName
    FROM Products P
    JOIN Firm F ON F.FirmID = P.FirmID
    WHERE F.FirmID = :firm_id
      AND P.productstatus = 'Active'
),

-- Latest AUM snapshot per product per year (highest month available)
product_aum_by_year AS (
    SELECT DISTINCT ON (A.ProductId, A.year)
        A.ProductId,
        A.year,
        A.aum
    FROM AssetFlowsProductCalculations A
    JOIN firm_products fp ON fp.ProductID = A.ProductId
    WHERE A.FlowsCategory = 'total'
      AND A.currency ILIKE 'us dollar%'
      AND A.aum IS NOT NULL
      AND A.aum > 0
    ORDER BY A.ProductId, A.year, A.month DESC
),

-- Annual net flows per product (sum of quarterly flow points)
product_flows_by_year AS (
    SELECT A.ProductId, A.year, SUM(A.NetFlows) AS flow
    FROM AssetFlowsProductCalculations A
    JOIN firm_products fp ON fp.ProductID = A.ProductId
    WHERE A.FlowsCategory = 'total'
      AND A.currency ILIKE 'us dollar%'
      AND A.month IN (3, 6, 9, 12)
    GROUP BY A.ProductId, A.year
),

-- Combine AUM + flows, add previous year AUM via LAG
combined AS (
    SELECT
        pa.ProductId,
        pa.year,
        pa.aum,
        pf.flow,
        LAG(pa.aum) OVER (
            PARTITION BY pa.ProductId ORDER BY pa.year
        ) AS prev_aum
    FROM product_aum_by_year pa
    LEFT JOIN product_flows_by_year pf
        ON pf.ProductId = pa.ProductId AND pf.year = pa.year
),

last_refresh AS (
    SELECT TO_CHAR(MAX(MAKE_DATE(year, month, 1)), 'YYYY-MM') AS last_updated
    FROM AssetFlowsProductCalculations A
    JOIN firm_products fp ON fp.ProductID = A.ProductId
    WHERE A.FlowsCategory = 'total'
      AND A.currency ILIKE 'us dollar%'
)

SELECT
    c.year,
    fp.ProductID  AS productid,
    fp.ProductName AS productname,
    c.aum,
    c.flow,
    c.prev_aum,
    lr.last_updated
FROM combined c
JOIN firm_products fp ON fp.ProductID = c.ProductId
CROSS JOIN last_refresh lr
ORDER BY c.year ASC, c.aum DESC NULLS LAST
