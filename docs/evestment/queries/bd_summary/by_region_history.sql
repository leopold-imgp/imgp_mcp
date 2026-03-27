-- BD Tab 4: AUM by geographic region, multi-year history.
-- One row per (year × domicile). Uses December snapshot for prior years,
-- latest available month for the current year.
-- Optional firm filter: NULL = universe aggregate.

WITH current_year_max_month AS (
    SELECT MAX(month) AS max_month
    FROM FirmAssetsAndAcctsByRegion
    WHERE year = EXTRACT(YEAR FROM CURRENT_DATE)
      AND currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
),

year_month_map AS (
    -- For each year: use December (prior years) or latest month (current year)
    SELECT DISTINCT
        year,
        CASE
            WHEN year < EXTRACT(YEAR FROM CURRENT_DATE) THEN 12
            ELSE (SELECT max_month FROM current_year_max_month)
        END AS target_month
    FROM FirmAssetsAndAcctsByRegion
    WHERE year >= EXTRACT(YEAR FROM CURRENT_DATE) - 10
      AND currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
),

latest AS (
    SELECT TO_CHAR(MAX(MAKE_DATE(year, month, 1)), 'YYYY-MM') AS last_updated
    FROM FirmAssetsAndAcctsByRegion
    WHERE currencyid = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
)

SELECT
    f.year,
    f.domicile                        AS region,
    SUM(f.assets)                     AS total_aum,
    SUM(f.account)                    AS accounts,
    (SELECT last_updated FROM latest) AS last_updated
FROM FirmAssetsAndAcctsByRegion f
JOIN year_month_map ym ON f.year = ym.year AND f.month = ym.target_month
WHERE f.currencyid = 1
  AND (:firm_id IS NULL OR f.FirmID = :firm_id)
  AND f.assets IS NOT NULL
  AND f.assets != 0
GROUP BY f.year, f.domicile
ORDER BY f.year ASC, total_aum DESC
