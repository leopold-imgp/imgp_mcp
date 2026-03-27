-- 5-year rolling net flows per product for a firm (USD only).
--
-- Gap fix vs PBI source (flows_product.sql): adds P.ProductName to SELECT.
-- Trailing 5 years relative to the firm's most recent data year.
-- Also includes 3-year cumulative flow per product (flows_cumm3).
-- FirmID filter added: WHERE F.FirmID = :firm_id.

WITH max_year AS (
    SELECT F.FirmID, MAX(A.year) AS max_y
    FROM Firm F
    LEFT JOIN Products P ON F.FirmID = P.FirmID
    LEFT JOIN AssetFlowsProductCalculations A ON A.ProductId = P.ProductID
    WHERE A.FlowsCategory = 'total'
      AND LOWER(A.currency) IN ('us dollar (usd)')
      AND F.FirmID = :firm_id
    GROUP BY F.FirmID
),

flows_cumm3 AS (
    SELECT A.ProductID, SUM(A.NetFlows) AS flows_cumm3
    FROM AssetFlowsProductCalculations A
    JOIN Products P ON P.ProductID = A.ProductId
    JOIN Firm F ON F.FirmID = P.FirmID
    WHERE A.FlowsCategory = 'total'
      AND LOWER(A.currency) IN ('us dollar (usd)')
      AND A.year BETWEEN EXTRACT(YEAR FROM CURRENT_DATE) - 3 AND EXTRACT(YEAR FROM CURRENT_DATE)
      AND F.FirmID = :firm_id
    GROUP BY A.ProductID
)

SELECT
    F.FirmID,
    P.ProductID,
    P.ProductName,
    A.year,
    SUM(A.NetFlows) AS netflow,
    f3.flows_cumm3
FROM Firm F
LEFT JOIN Products P ON F.FirmID = P.FirmID
LEFT JOIN AssetFlowsProductCalculations A ON A.ProductId = P.ProductID
LEFT JOIN max_year mx ON mx.FirmID = F.FirmID
LEFT JOIN flows_cumm3 f3 ON f3.ProductID = P.ProductID
WHERE A.FlowsCategory = 'total'
  AND LOWER(A.currency) IN ('us dollar (usd)')
  AND A.year BETWEEN mx.max_y - 5 AND mx.max_y
  AND F.FirmID = :firm_id
GROUP BY F.FirmID, P.ProductID, P.ProductName, A.year, f3.flows_cumm3
ORDER BY P.ProductID, A.year
