-- Annual AUM + net flows per product for a firm (USD only).
--
-- Bug fix vs PBI source (FirmByProductName.sql): adds WHERE F.FirmID = :firm_id.
-- Returns one row per (ProductID, year): FirmID, ProductID, ProductName, year, aum, netflow.
-- DISTINCT ON (ProductId, year) picks the latest month's AUM per year.
-- FlowsCategory = 'total', currency = 'us dollar (usd)'.

SELECT
    F.FirmID,
    P.ProductID,
    P.ProductName,
    A.year,
    A.aum,
    A.netflow
FROM Firm F
LEFT JOIN Products P ON F.FirmID = P.FirmID
LEFT JOIN (
    SELECT DISTINCT ON (ProductId, year)
        ProductId,
        year,
        aum,
        SUM(NetFlows) OVER (PARTITION BY ProductId, year) AS netflow
    FROM AssetFlowsProductCalculations
    WHERE FlowsCategory = 'total'
      AND LOWER(currency) = 'us dollar (usd)'
    ORDER BY ProductId, year, month DESC
) A ON A.ProductId = P.ProductID
WHERE P.productstatus = 'Active'
  AND F.FirmID = :firm_id
ORDER BY P.ProductID, A.year
