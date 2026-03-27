-- equity_owners.sql
-- All equity-owning professionals for a firm (present only, deduped by DENSE_RANK).
-- Ported from pbi/Equity_Owners.sql:
--   + added AND f.FirmID = :firm_id to WHERE
--   + added fip.FirstName and fip.LastName as separate columns

WITH scope AS (
    SELECT
        f.FirmID,
        fip.FirstName,
        fip.LastName,
        CONCAT(fip.FirstName, ' ', fip.LastName) AS name,
        fip.title,
        fip.StartIndustryYr,
        fip.StartFirmYr,
        fip.EquityOwnership,
        fip.OwnershipRange,
        CASE
            WHEN fip.EffectiveTerminationDate IS NULL THEN 'Present'
            ELSE 'Left'
        END AS Status,
        fip.InvestmentProfessionalID
    FROM firm f
    LEFT JOIN FirmInvestmentProfessionals fip ON f.FirmID = fip.FirmID
    WHERE f.FirmID = :firm_id
      AND fip.LastName IS NOT NULL
      AND fip.EquityOwnership = 'Yes'
)

SELECT *
FROM (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY FirmID, name ORDER BY InvestmentProfessionalID) AS personInd
    FROM scope
    WHERE status = 'Present'
) a
WHERE personInd = 1
