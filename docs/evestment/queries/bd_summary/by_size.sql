-- BD Summary: AUM aggregated by mandate / account size bucket.
-- Optional firm filter: pass firm_id (integer) or NULL for universe aggregate.
-- Uses the global latest (max year, max month within that year).
--
-- Response shape per row: { size_bucket, total_aum, accounts, last_updated }
-- Top-level totals computed in Python from the rows.

WITH latest AS (
    SELECT year AS max_year, month AS max_month
    FROM FirmAssetsAndAcctsByMandateSize
    WHERE currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
    ORDER BY year DESC, month DESC
    LIMIT 1
)

SELECT
    CASE f.MandateSize
        WHEN '< $1 million'       THEN '< $1 Million'
        WHEN '$1 - 10 million'    THEN '$1 - $10 Million'
        WHEN '$10 - 100 million'  THEN '$10 - $100 Million'
        WHEN '$100 - 500 million' THEN '$100 - $500 Million'
        WHEN '> $500 million'     THEN '> $500 Million'
        ELSE f.MandateSize
    END                                                      AS size_bucket,
    SUM(f.TotalAssets)                                      AS total_aum,
    SUM(f.TotalAccounts)                                    AS accounts,
    TO_CHAR(MAKE_DATE(l.max_year, l.max_month, 1), 'YYYY-MM') AS last_updated
FROM FirmAssetsAndAcctsByMandateSize f
JOIN latest l ON f.year = l.max_year AND f.month = l.max_month
WHERE f.currencyid = 1
  AND (:firm_id IS NULL OR f.FirmID = :firm_id)
  AND f.TotalAssets IS NOT NULL
GROUP BY size_bucket, l.max_year, l.max_month
ORDER BY total_aum DESC
