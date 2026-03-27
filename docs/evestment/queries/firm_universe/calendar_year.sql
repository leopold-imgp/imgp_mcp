SELECT DISTINCT year
FROM FirmAssetsAndAcctsSummary
WHERE CurrencyId = 1
  AND year IS NOT NULL
ORDER BY year DESC
