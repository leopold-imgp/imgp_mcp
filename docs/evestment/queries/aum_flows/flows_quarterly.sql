SELECT
    F.FirmID                  AS firmid,
    Year                      AS year,
    Month                     AS month,
    SUM(NetFlows)             AS netflow,
    MAKE_DATE(year, month, 1) AS dated
FROM Firm F
LEFT JOIN Products P ON F.FirmID = P.FirmID
LEFT JOIN AssetFlowsProductCalculations A ON A.ProductId = P.ProductID
WHERE F.FirmID = :firm_id
  AND FlowsCategory = 'total'
  AND a.currency IN ('us dollar (usd)', 'US Dollar (USD)')
  AND month IN (3, 6, 9, 12)
  AND MAKE_DATE(year, month, 1) >= (CURRENT_DATE - INTERVAL '5 years')
GROUP BY F.FirmID, Year, Month
ORDER BY year, month
