SELECT *
FROM FirmAssetsAndAcctsByAssetClass
WHERE FirmID = :firm_id
  AND currencyid = 1
  AND (year, month) = (
      SELECT year, MAX(month)
      FROM FirmAssetsAndAcctsByAssetClass
      WHERE FirmID = :firm_id
        AND currencyid = 1
        AND year = (
            SELECT MAX(year)
            FROM FirmAssetsAndAcctsByAssetClass
            WHERE FirmID = :firm_id
              AND currencyid = 1
        )
      GROUP BY year
  )
