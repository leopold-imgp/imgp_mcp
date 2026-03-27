SELECT
    f.firmid,
    f.mandatetype,
    CASE
      WHEN MandateType ILIKE '%Alternative%' THEN 'Alternatives'
      WHEN MandateType ILIKE '%Equity%'      THEN 'Equity'
      WHEN MandateType ILIKE '%Balanced%'    THEN 'Balanced/Multi-Asset'
      WHEN MandateType ILIKE '%Bond%'
        OR MandateType ILIKE '%Fixed Income%' THEN 'Bonds/Fixed Income'
      ELSE 'Other'
    END AS Grouped,
    f.totalassets,
    f.separateaccountassets,
    f.commingledaccounts,
    f.commingledfundassets,
    f.totalaccounts,
    f.mfretailaccounts,
    f.mfretailassets,
    f.mfinstitutionalaccounts,
    f.mfinstitutionalassets,
    f.year
FROM FirmAssetsAndAcctsByMandateType f
WHERE f.FirmID = :firm_id
  AND f.CurrencyId = 1
  AND (f.year, f.month) = (
      SELECT year, MAX(month)
      FROM FirmAssetsAndAcctsByMandateType
      WHERE FirmID = :firm_id
        AND CurrencyId = 1
        AND year = (
            SELECT MAX(year)
            FROM FirmAssetsAndAcctsByMandateType
            WHERE FirmID = :firm_id
              AND CurrencyId = 1
        )
      GROUP BY year
  )
