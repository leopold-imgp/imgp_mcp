SELECT
    year,
    Grouped,
    SUM(totalassets) AS totalassets
FROM (
    SELECT
        f.year,
        CASE
          WHEN MandateType ILIKE '%Alternative%' THEN 'Alternatives'
          WHEN MandateType ILIKE '%Equity%'      THEN 'Equity'
          WHEN MandateType ILIKE '%Balanced%'    THEN 'Balanced/Multi-Asset'
          WHEN MandateType ILIKE '%Bond%'
            OR MandateType ILIKE '%Fixed Income%' THEN 'Bonds/Fixed Income'
          ELSE 'Other'
        END AS Grouped,
        f.totalassets
    FROM FirmAssetsAndAcctsByMandateType f
    WHERE f.firmid = :firm_id
      AND f.CurrencyId = 1
      AND year >= EXTRACT(YEAR FROM CURRENT_DATE) - 10
      AND (
        (year < EXTRACT(YEAR FROM CURRENT_DATE) AND month = 12)
        OR
        (year = EXTRACT(YEAR FROM CURRENT_DATE)
         AND month = (
           SELECT MAX(month)
           FROM FirmAssetsAndAcctsByMandateType
           WHERE firmid = :firm_id
             AND year = EXTRACT(YEAR FROM CURRENT_DATE)
         ))
      )
) grouped
GROUP BY year, Grouped
ORDER BY year, Grouped
