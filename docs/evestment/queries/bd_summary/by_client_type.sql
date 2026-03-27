-- BD Summary: AUM aggregated by client type.
-- Optional firm filter: pass firm_id (integer) or NULL for universe aggregate.
-- Uses the global latest (max year, max month within that year).
--
-- Response shape per row: { client_type, total_aum, accounts, last_updated }

WITH latest AS (
    SELECT year AS max_year, month AS max_month
    FROM FirmAssetsAndAcctsByClientType
    WHERE currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
    ORDER BY year DESC, month DESC
    LIMIT 1
)

SELECT
    f.ClientType                                             AS client_type,
    SUM(f.TotalAssets)                                      AS total_aum,
    SUM(f.TotalAccounts)                                    AS accounts,
    TO_CHAR(MAKE_DATE(l.max_year, l.max_month, 1), 'YYYY-MM') AS last_updated
FROM FirmAssetsAndAcctsByClientType f
JOIN latest l ON f.year = l.max_year AND f.month = l.max_month
WHERE f.currencyid = 1
  AND (:firm_id IS NULL OR f.FirmID = :firm_id)
  AND f.TotalAssets IS NOT NULL
  AND f.TotalAssets != 0
GROUP BY f.ClientType, l.max_year, l.max_month
ORDER BY total_aum DESC
