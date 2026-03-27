SELECT
    firmid,
    ClientType,
    TotalAssets,
    TotalAccounts,
    year
FROM FirmAssetsAndAcctsByClientType
WHERE FirmID = :firm_id
  AND currencyid = 1
  AND (year, month) = (
      SELECT year, MAX(month)
      FROM FirmAssetsAndAcctsByClientType
      WHERE FirmID = :firm_id
        AND currencyid = 1
        AND year = (
            SELECT MAX(year)
            FROM FirmAssetsAndAcctsByClientType
            WHERE FirmID = :firm_id
              AND currencyid = 1
        )
      GROUP BY year
  )
  AND TotalAssets IS NOT NULL
  AND TotalAssets != 0
