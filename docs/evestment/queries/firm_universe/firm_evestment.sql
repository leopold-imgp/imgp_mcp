WITH
-- Find the latest year with AUM data
max_year AS (
    SELECT MAX(year) AS yr FROM FirmAssetsAndAcctsSummary WHERE CurrencyId = 1
),

-- AUM for the latest available year (sum across all mandates)
latest_aum AS (
    SELECT
        s.FirmID,
        SUM(s.TotalTotalAssets) AS last_aum
    FROM FirmAssetsAndAcctsSummary s
    CROSS JOIN max_year m
    WHERE s.year = m.yr
      AND s.CurrencyId = 1
    GROUP BY s.FirmID
),

-- AUM 5 years before the latest year
aum_5yr_ago AS (
    SELECT
        s.FirmID,
        SUM(s.TotalTotalAssets) AS five_years_ago
    FROM FirmAssetsAndAcctsSummary s
    CROSS JOIN max_year m
    WHERE s.year = (m.yr - 5)
      AND s.CurrencyId = 1
    GROUP BY s.FirmID
),

-- Cumulative net flows for the last 5 calendar years
flows_5yr AS (
    SELECT
        f.FirmID,
        SUM(a.NetFlows) AS flows_cumm5
    FROM Firm f
    LEFT JOIN Products p ON f.FirmID = p.FirmID
    LEFT JOIN AssetFlowsProductCalculations a ON a.ProductId = p.ProductID
    WHERE a.FlowsCategory = 'total'
      AND a.currency IN ('us dollar (usd)', 'US Dollar (USD)')
      AND a.year BETWEEN EXTRACT(YEAR FROM CURRENT_DATE) - 5 AND EXTRACT(YEAR FROM CURRENT_DATE)
    GROUP BY f.FirmID
),

-- Latest headcount snapshot per firm (most recent year+month row)
-- Provides both total employees and count of investment professionals
headcount_max_date AS (
    SELECT FirmID, MAX(year * 100 + month) AS max_ym
    FROM FirmProfessionalMgmtTeam
    GROUP BY FirmID
),

latest_headcount AS (
    SELECT
        h.FirmID,
        h.totalemployees AS employees_last,
        COALESCE(h.portfoliomgrs, 0)
            + COALESCE(h.researchanalysts, 0)
            + COALESCE(h.traders, 0)
            + COALESCE(h.economists, 0) AS nb_prof
    FROM FirmProfessionalMgmtTeam h
    JOIN headcount_max_date hmd
        ON h.FirmID = hmd.FirmID
        AND (h.year * 100 + h.month) = hmd.max_ym
)

-- Main SELECT
SELECT
    'ev_' || CAST(f.FirmID AS VARCHAR) AS firmid,
    NULL AS imdb_id,
    f.FirmID AS evestment_id,
    f.FirmLegal AS firmlegal,
    f.FirmCountry AS firmcountry,
    f.FirmCity AS firmcity,
    f.FirmState AS firmstate,
    f.FirmYearFounded AS firmyearfounded,
    f.firmwebsite AS website,
    la.last_aum,
    lh.employees_last,
    a5.five_years_ago,
    fl.flows_cumm5,
    lh.nb_prof,
    NULL AS analyst,
    NULL AS researchphase,
    NULL AS contact_name,
    NULL AS contact_email,
    NULL AS coverage_date,
    NULL AS nda_date,
    NULL AS firm_view,
    'eVestment' AS source
FROM Firm f
LEFT JOIN latest_aum la ON la.FirmID = f.FirmID
LEFT JOIN aum_5yr_ago a5 ON a5.FirmID = f.FirmID
LEFT JOIN flows_5yr fl ON fl.FirmID = f.FirmID
LEFT JOIN latest_headcount lh ON lh.FirmID = f.FirmID
ORDER BY f.firmlegal
