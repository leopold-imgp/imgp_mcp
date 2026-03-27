WITH max_year AS (
    SELECT MAX(year) AS yr FROM FirmAssetsAndAcctsSummary WHERE CurrencyId = 1
),

latest_aum_per_firm AS (
    SELECT
        s.FirmID,
        SUM(s.TotalTotalAssets) AS total_aum
    FROM FirmAssetsAndAcctsSummary s
    CROSS JOIN max_year m
    WHERE s.year = m.yr
      AND s.CurrencyId = 1
    GROUP BY s.FirmID
)

SELECT
    MIN(total_aum)                                                         AS min_aum,
    MAX(total_aum)                                                         AS max_aum,
    PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_aum)               AS p25_aum,
    PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY total_aum)               AS p50_aum,
    PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_aum)               AS p75_aum
FROM latest_aum_per_firm
WHERE total_aum IS NOT NULL
