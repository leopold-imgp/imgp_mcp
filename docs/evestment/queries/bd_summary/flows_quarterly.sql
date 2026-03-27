-- BD Summary: net flows by quarter, trailing 20 quarters (5 years).
-- Optional firm filter: pass firm_id (integer) or NULL for universe aggregate.
--
-- Response shape per row: { dated, year, quarter, netflow }
-- dated = MAKE_DATE(year, month, 1) — first day of quarter-end month.
-- quarter = 1 (Mar), 2 (Jun), 3 (Sep), 4 (Dec).

SELECT
    MAKE_DATE(A.year, A.month, 1)   AS dated,
    A.year,
    CASE A.month
        WHEN 3  THEN 1
        WHEN 6  THEN 2
        WHEN 9  THEN 3
        WHEN 12 THEN 4
    END                             AS quarter,
    SUM(A.NetFlows)                 AS netflow
FROM Firm F
LEFT JOIN Products P ON F.FirmID = P.FirmID
LEFT JOIN AssetFlowsProductCalculations A ON A.ProductId = P.ProductID
WHERE A.FlowsCategory = 'total'
  AND A.currency ILIKE 'us dollar%'
  AND A.month IN (3, 6, 9, 12)
  AND A.year >= (EXTRACT(YEAR FROM CURRENT_DATE)::int - 5)
  AND (:firm_id IS NULL OR F.FirmID = :firm_id)
GROUP BY A.year, A.month
ORDER BY A.year, A.month
