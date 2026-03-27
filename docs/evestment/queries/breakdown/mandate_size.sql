SELECT
    FirmID,
    CASE MandateSize
      WHEN '< $1 million'       THEN '<$1M'
      WHEN '$1 - 10 million'    THEN '$1-10M'
      WHEN '$10 - 100 million'  THEN '$10-100M'
      WHEN '$100 - 500 million' THEN '$100-500M'
      WHEN '> $500 million'     THEN '>$500M'
      ELSE MandateSize
    END AS MandateSize,
    TotalAssets,
    TotalAccounts
FROM FirmAssetsAndAcctsByMandateSize
WHERE FirmID = :firm_id
  AND currencyid = 1
  AND (year, month) = (
      SELECT year, MAX(month)
      FROM FirmAssetsAndAcctsByMandateSize
      WHERE FirmID = :firm_id
        AND currencyid = 1
        AND year = (
            SELECT MAX(year)
            FROM FirmAssetsAndAcctsByMandateSize
            WHERE FirmID = :firm_id
              AND currencyid = 1
        )
      GROUP BY year
  )
