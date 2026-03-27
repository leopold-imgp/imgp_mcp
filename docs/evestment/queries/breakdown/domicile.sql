SELECT
    FirmID,
    domicile,
    assets,
    account,
    year
FROM FirmAssetsAndAcctsByRegion
WHERE FirmID = :firm_id
  AND currencyid = 1
  AND (year, month) = (
      SELECT year, MAX(month)
      FROM FirmAssetsAndAcctsByRegion
      WHERE FirmID = :firm_id
        AND currencyid = 1
        AND year = (
            SELECT MAX(year)
            FROM FirmAssetsAndAcctsByRegion
            WHERE FirmID = :firm_id
              AND currencyid = 1
        )
      GROUP BY year
  )
  AND assets IS NOT NULL
  AND assets != 0
ORDER BY assets DESC
