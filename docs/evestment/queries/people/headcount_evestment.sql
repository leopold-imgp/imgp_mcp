-- headcount_evestment.sql
-- Headcount by role + gain/loss turnover + current professional count for a firm.
-- Base structure from pbi/Split_by_gain_loss.sql (superset of Employees.sql).
-- Added:
--   + nb_prof CTE from pbi/Employees.sql (COUNT DISTINCT employed professionals)
--   + WHERE p.FirmID = :firm_id in nb_empl CTE
--   + AND gl.FirmID = :firm_id explicit filter on FirmProfessionalsLostGained join
--   + LEFT JOIN nb_prof ON nb_prof.FirmID = p.FirmID in final SELECT
--   + Renamed: pm → portfoliomgrs, analyst → researchanalysts (per spec)

WITH pre AS (
    SELECT
        MAX(make_date(year, month, 01)) AS max_date,
        firmid,
        year
    FROM FirmProfessionalMgmtTeam
    GROUP BY firmid, year
),

nb_empl AS (
    SELECT
        p.year,
        p.FirmID,
        PortfolioMgrs,
        ResearchAnalysts,
        Traders,
        Economists,
        ClientService,
        Marketing,
        OtherStaff,
        Administration,
        Monitoring,
        TotalEmployees
    FROM FirmProfessionalMgmtTeam p
    INNER JOIN pre ON pre.FirmID = p.FirmID
        AND pre.year = p.year
        AND make_date(p.year, p.month, 01) = pre.max_date
    WHERE p.FirmID = :firm_id
),

nb_prof AS (
    SELECT
        COUNT(DISTINCT InvestmentProfessionalID) AS nb_prof,
        FirmID
    FROM FirmInvestmentProfessionals
    WHERE status = 'Employed'
    GROUP BY FirmID
)

SELECT
    p.firmid,
    p.year,
    SUM(PortfolioMgrsGained) + SUM(AnalystsGained) + SUM(tradersgained) + SUM(marketinggained) AS gain_total,
    SUM(PortfolioMgrslost)   + SUM(AnalystsLost)   + SUM(TradersLost)   + SUM(MarketingLost)   AS loss_total,
    SUM(PortfolioMgrsGained) AS pm_gain,
    SUM(AnalystsGained)      AS analyst_gain,
    SUM(tradersgained)       AS traders_gain,
    SUM(marketinggained)     AS marketing_gain,
    SUM(PortfolioMgrslost)   AS pm_loss,
    SUM(AnalystsLost)        AS analyst_lost,
    SUM(TradersLost)         AS traders_loss,
    SUM(MarketingLost)       AS marketing_loss,
    PortfolioMgrs            AS portfoliomgrs,
    ResearchAnalysts         AS researchanalysts,
    Traders                  AS traders,
    economists,
    ClientService            AS client_service,
    marketing,
    OtherStaff               AS other_staff,
    administration,
    monitoring,
    TotalEmployees,
    np.nb_prof
FROM nb_empl p
LEFT JOIN FirmProfessionalsLostGained gl
    ON gl.FirmID = p.FirmID
    AND gl.year  = p.year
    AND gl.FirmID = :firm_id
LEFT JOIN nb_prof np ON np.FirmID = p.FirmID
GROUP BY
    p.FirmID,
    p.year,
    PortfolioMgrs,
    ResearchAnalysts,
    Traders,
    Economists,
    ClientService,
    Marketing,
    OtherStaff,
    Administration,
    Monitoring,
    TotalEmployees,
    np.nb_prof
ORDER BY p.year
