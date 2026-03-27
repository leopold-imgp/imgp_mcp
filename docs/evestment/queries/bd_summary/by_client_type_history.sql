-- BD Tab 4: AUM by client type, multi-year history.
-- One row per (year × client type). Uses December snapshot for prior years,
-- latest available month for the current year.
-- Optional firm filter: NULL = universe aggregate.

WITH current_year_max_month AS (
    SELECT MAX(month) AS max_month
    FROM FirmAssetsAndAcctsByClientType
    WHERE year = EXTRACT(YEAR FROM CURRENT_DATE)
      AND currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
),

year_month_map AS (
    SELECT DISTINCT
        year,
        CASE
            WHEN year < EXTRACT(YEAR FROM CURRENT_DATE) THEN 12
            ELSE (SELECT max_month FROM current_year_max_month)
        END AS target_month
    FROM FirmAssetsAndAcctsByClientType
    WHERE year >= EXTRACT(YEAR FROM CURRENT_DATE) - 10
      AND currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
),

latest AS (
    SELECT TO_CHAR(MAX(MAKE_DATE(year, month, 1)), 'YYYY-MM') AS last_updated
    FROM FirmAssetsAndAcctsByClientType
    WHERE currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
)

SELECT
    f.year,
    f.ClientType                      AS client_type,
    SUM(f.TotalAssets)                AS total_aum,
    SUM(f.TotalAccounts)              AS accounts,
    (SELECT last_updated FROM latest) AS last_updated
FROM FirmAssetsAndAcctsByClientType f
JOIN year_month_map ym ON f.year = ym.year AND f.month = ym.target_month
WHERE f.currencyid = 1
  AND (:firm_id IS NULL OR f.FirmID = :firm_id)
  AND f.TotalAssets IS NOT NULL
  AND f.TotalAssets != 0
GROUP BY f.year, f.ClientType
ORDER BY f.year ASC, total_aum DESC
