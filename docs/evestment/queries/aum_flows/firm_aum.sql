WITH last_date AS (
    SELECT
        MAX(MAKE_DATE(year, month, 01)) AS max_date,
        year,
        firmID
    FROM FirmAssetsAndAcctsSummary
    WHERE firmid = :firm_id
      AND Month IN (3, 6, 9, 12)
      AND CurrencyId = 1
    GROUP BY firmID, year
),

net_flows AS (
    SELECT
        F.FirmID,
        SUM(NetFlows) AS netflow,
        year
    FROM Firm F
    LEFT JOIN Products P ON F.FirmID = P.FirmID
    LEFT JOIN AssetFlowsProductCalculations A ON A.ProductId = P.ProductID
    WHERE F.FirmID = :firm_id
      AND FlowsCategory = 'total'
      AND a.currency IN ('us dollar (usd)', 'US Dollar (USD)')
    GROUP BY F.FirmID, year
),

pre AS (
    SELECT
        f.firmid,
        f.year,
        totaltotalassets
    FROM FirmAssetsAndAcctsSummary f
    INNER JOIN last_date ld
        ON ld.firmID = f.FirmID
       AND MAKE_DATE(f.year, f.month, 01) = ld.max_date
    WHERE f.firmid = :firm_id
      AND CurrencyId = 1
      AND totaltotalassets IS NOT NULL
),

flow_cumm_5 AS (
    SELECT
        F.FirmID,
        SUM(NetFlows) AS flows_cumm5
    FROM Firm F
    LEFT JOIN Products P ON F.FirmID = P.FirmID
    LEFT JOIN AssetFlowsProductCalculations A ON A.ProductId = P.ProductID
    WHERE F.FirmID = :firm_id
      AND FlowsCategory = 'total'
      AND a.currency IN ('us dollar (usd)', 'US Dollar (USD)')
      AND year BETWEEN EXTRACT(YEAR FROM CURRENT_DATE) - 5
                   AND EXTRACT(YEAR FROM CURRENT_DATE)
    GROUP BY F.FirmID
)

SELECT
    f.firmid,
    f.year,
    totaltotalassets,
    LAG(totaltotalassets, 1) OVER (PARTITION BY f.firmid ORDER BY f.year ASC) AS previous,
    nf.netflow,
    fc.flows_cumm5,
    (
        SELECT TO_CHAR(MAX(MAKE_DATE(year, month, 1)), 'YYYY-MM')
        FROM FirmAssetsAndAcctsSummary
        WHERE firmid = :firm_id
          AND Month IN (3, 6, 9, 12)
          AND CurrencyId = 1
    ) AS last_updated
FROM pre f
LEFT JOIN net_flows nf ON nf.firmid = f.firmid AND nf.year = f.year
LEFT JOIN flow_cumm_5 fc ON fc.firmid = f.firmid
ORDER BY f.year ASC
