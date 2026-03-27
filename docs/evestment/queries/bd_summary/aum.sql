-- BD Summary: aggregate AUM + net flows by year.
-- Optional firm filter: pass firm_id (integer) or NULL for universe aggregate.
--
-- Response shape per row: { year, aum, netflow, last_updated }
-- aum / netflow are in millions USD.

WITH firm_latest_per_year AS (
    -- For each firm (or the selected firm), get the latest month's AUM per year.
    -- DISTINCT ON picks the highest month within each (firmid, year) combination.
    SELECT DISTINCT ON (firmid, year)
        firmid,
        year,
        month,
        totaltotalassets
    FROM FirmAssetsAndAcctsSummary
    WHERE currencyid = 1
      AND month IN (3, 6, 9, 12)
      AND totaltotalassets IS NOT NULL
      AND (:firm_id IS NULL OR firmid = :firm_id)
    ORDER BY firmid, year, month DESC
),

aum_by_year AS (
    SELECT
        year,
        SUM(totaltotalassets) AS aum
    FROM firm_latest_per_year
    GROUP BY year
),

net_flows AS (
    SELECT
        A.year,
        SUM(A.NetFlows) AS netflow
    FROM Firm F
    LEFT JOIN Products P ON F.FirmID = P.FirmID
    LEFT JOIN AssetFlowsProductCalculations A ON A.ProductId = P.ProductID
    WHERE A.FlowsCategory = 'total'
      AND A.currency ILIKE 'us dollar%'
      AND (:firm_id IS NULL OR F.FirmID = :firm_id)
    GROUP BY A.year
)

SELECT
    a.year,
    a.aum,
    nf.netflow,
    (
        SELECT TO_CHAR(MAX(MAKE_DATE(year, month, 1)), 'YYYY-MM')
        FROM FirmAssetsAndAcctsSummary
        WHERE currencyid = 1
          AND month IN (3, 6, 9, 12)
          AND (:firm_id IS NULL OR firmid = :firm_id)
    ) AS last_updated
FROM aum_by_year a
LEFT JOIN net_flows nf ON nf.year = a.year
ORDER BY a.year ASC
