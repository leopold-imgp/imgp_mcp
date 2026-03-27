-- BD Summary: AUM aggregated by investment vehicle type.
-- Derived by unpivoting vehicle-type columns from FirmAssetsAndAcctsByMandateType.
-- Optional firm filter: pass firm_id (integer) or NULL for universe aggregate.
-- Uses the global latest (max year, max month within that year).
--
-- Vehicle types mapped from table columns:
--   separateaccountassets  → 'Segregated/Separated'
--   commingledfundassets   → 'Commingled/Pooled'
--   mfretailassets + mfinstitutionalassets → 'Mutual Fund'
--
-- Response shape per row: { vehicle_type, total_aum, accounts, last_updated }

WITH latest AS (
    SELECT year AS max_year, month AS max_month
    FROM FirmAssetsAndAcctsByMandateType
    WHERE CurrencyId = 1
      AND (:firm_id IS NULL OR FirmID = :firm_id)
    ORDER BY year DESC, month DESC
    LIMIT 1
),

snapshot AS (
    SELECT
        f.separateaccountassets,
        f.commingledfundassets,
        f.mfretailassets,
        f.mfinstitutionalassets,
        f.totalaccounts,
        f.commingledaccounts,
        f.mfretailaccounts,
        f.mfinstitutionalaccounts
    FROM FirmAssetsAndAcctsByMandateType f
    JOIN latest l ON f.year = l.max_year AND f.month = l.max_month
    WHERE f.CurrencyId = 1
      AND (:firm_id IS NULL OR f.FirmID = :firm_id)
)

SELECT
    vehicle_type,
    SUM(vehicle_assets)   AS total_aum,
    SUM(vehicle_accounts) AS accounts,
    (SELECT TO_CHAR(MAKE_DATE(max_year, max_month, 1), 'YYYY-MM') FROM latest) AS last_updated
FROM (
    SELECT
        'Segregated/Separated'                        AS vehicle_type,
        separateaccountassets                         AS vehicle_assets,
        GREATEST(
            COALESCE(totalaccounts, 0)
            - COALESCE(commingledaccounts, 0)
            - COALESCE(mfretailaccounts, 0)
            - COALESCE(mfinstitutionalaccounts, 0),
            0
        )                                             AS vehicle_accounts
    FROM snapshot

    UNION ALL

    SELECT
        'Commingled/Pooled'       AS vehicle_type,
        commingledfundassets      AS vehicle_assets,
        commingledaccounts        AS vehicle_accounts
    FROM snapshot

    UNION ALL

    SELECT
        'Mutual Fund'                                   AS vehicle_type,
        COALESCE(mfretailassets, 0)
        + COALESCE(mfinstitutionalassets, 0)            AS vehicle_assets,
        COALESCE(mfretailaccounts, 0)
        + COALESCE(mfinstitutionalaccounts, 0)          AS vehicle_accounts
    FROM snapshot
) v
WHERE vehicle_assets IS NOT NULL
  AND vehicle_assets > 0
GROUP BY vehicle_type
ORDER BY total_aum DESC
