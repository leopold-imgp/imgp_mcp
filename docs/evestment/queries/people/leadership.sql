-- leadership.sql
-- Top executives for a firm (present only, deduped by DENSE_RANK).
-- Ported from pbi/Top_Position.sql:
--   + added AND f.FirmID = :firm_id to scope WHERE
--   + upgraded LIKE → ILIKE for title patterns
--   + added AND Status = 'Present' to outer WHERE

WITH scope AS (
    SELECT
        f.FirmID,
        fip.FirstName,
        fip.LastName,
        CONCAT(fip.FirstName, ' ', fip.LastName) AS name,
        fip.title,
        fip.FullBiography,
        fip.StartIndustryYr,
        fip.StartFirmYr,
        fip.EquityOwnership,
        fip.OwnershipRange,
        fip.InvestmentProfessionalID,
        fip.EffectiveTerminationDate,
        CASE
            WHEN fip.EffectiveTerminationDate IS NULL THEN 'Present'
            ELSE 'Left'
        END AS Status
    FROM firm f
    LEFT JOIN FirmInvestmentProfessionals fip ON f.FirmID = fip.FirmID
    WHERE f.FirmID = :firm_id
      AND (
          fip.title ILIKE '%Chief%'
          OR fip.title ILIKE '%ead%'
          OR fip.title IN ('CEO', 'COO', 'CTO', 'CFO')
          OR fip.title ILIKE '%anaging%'
          OR fip.title ILIKE '%hairman%'
          OR fip.title ILIKE '%resident%'
      )
)

SELECT *,
    CASE
        WHEN StartIndustryYr IS NOT NULL AND StartIndustryYr ~ '^[0-9]+$'
        THEN EXTRACT(YEAR FROM NOW()) - CAST(StartIndustryYr AS INTEGER)
    END AS exper_ind,
    CASE
        WHEN StartFirmYr IS NOT NULL AND StartFirmYr ~ '^[0-9]+$'
        THEN EXTRACT(YEAR FROM NOW()) - CAST(StartFirmYr AS INTEGER)
    END AS comp_ind,
    COUNT(*) OVER () AS nb_leaders
FROM (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY FirmID, name ORDER BY InvestmentProfessionalID) AS personInd
    FROM scope
) a
WHERE personInd = 1
  AND Status = 'Present'
