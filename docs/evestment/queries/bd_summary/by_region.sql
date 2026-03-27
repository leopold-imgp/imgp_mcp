-- BD Summary: AUM aggregated by geographic region (domicile).
-- Optional firm filter: pass firm_id (integer) or NULL for universe aggregate.
-- Uses the global latest (max year, max month within that year).
--
-- Response shape per row: { region, total_aum, accounts, last_updated }

WITH latest AS (
    -- Single scan: sort by (year DESC, month DESC) and take the first row.
    SELECT year AS max_year, month AS max_month
    FROM FirmAssetsAndAcctsByRegion
    WHERE currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
    ORDER BY year DESC, month DESC
    LIMIT 1
)

SELECT
    f.domicile                                               AS region,
    SUM(f.assets)                                           AS total_aum,
    SUM(f.account)                                          AS accounts,
    TO_CHAR(MAKE_DATE(l.max_year, l.max_month, 1), 'YYYY-MM') AS last_updated
FROM FirmAssetsAndAcctsByRegion f
JOIN latest l ON f.year = l.max_year AND f.month = l.max_month
WHERE f.currencyid = 1
  AND (:firm_id IS NULL OR f.FirmID = :firm_id)
  AND f.assets IS NOT NULL
  AND f.assets != 0
GROUP BY f.domicile, l.max_year, l.max_month
ORDER BY total_aum DESC
