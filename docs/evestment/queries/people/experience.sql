-- experience.sql
-- Career timelines for top executives at a firm.
-- Ported from pbi/Experience_Top.sql (as-is, minimal changes):
--   + added AND f.FirmID = :firm_id to EVERY UNION ALL branch in the base CTE
--   + upgraded LIKE → ILIKE for title patterns in all 4 branches
--   + added ORDER BY InvestmentProfessionalID, start ASC at end

WITH base AS (
    -- Branch 1: Firm1Name career entry
    SELECT
        f.FirmID,
        COALESCE(fip.StartIndustryYr, fip.Firm1StartYr, fip.Firm2StartYr, fip.Firm3StartYr, fip.StartFirmYr) AS StartIndustryYr,
        fip.EffectiveTerminationDate,
        fip.Firm1Name AS company,
        fip.InvestmentProfessionalID,
        CONCAT(fip.FirstName, ' ', fip.LastName) AS name,
        fip.Firm1Title AS title,
        CAST(CONCAT(fip.Firm1StartYr, '-01-01') AS date) AS start
    FROM FirmInvestmentProfessionals fip
    INNER JOIN Firm f ON f.FirmID = fip.FirmID
    WHERE fip.Firm1Name IS NOT NULL
      AND fip.Firm1StartYr IS NOT NULL
      AND fip.LastName IS NOT NULL
      AND (
          fip.title ILIKE '%Chief%'
          OR fip.title ILIKE '%ead%'
          OR fip.title IN ('CEO', 'COO', 'CTO', 'CFO')
          OR fip.title ILIKE '%anaging%'
          OR fip.title ILIKE '%hairman%'
          OR fip.title ILIKE '%resident%'
      )
      AND f.FirmID = :firm_id

    UNION ALL

    -- Branch 2: Firm2Name career entry
    SELECT
        f.FirmID,
        COALESCE(fip.StartIndustryYr, fip.Firm1StartYr, fip.Firm2StartYr, fip.Firm3StartYr, fip.StartFirmYr) AS StartIndustryYr,
        fip.EffectiveTerminationDate,
        fip.Firm2Name AS company,
        fip.InvestmentProfessionalID,
        CONCAT(fip.FirstName, ' ', fip.LastName) AS name,
        fip.Firm2Title AS title,
        CAST(CONCAT(fip.Firm2StartYr, '-01-01') AS date) AS start
    FROM FirmInvestmentProfessionals fip
    INNER JOIN Firm f ON f.FirmID = fip.FirmID
    WHERE fip.Firm2Name IS NOT NULL
      AND fip.Firm2StartYr IS NOT NULL
      AND fip.LastName IS NOT NULL
      AND (
          fip.title ILIKE '%Chief%'
          OR fip.title ILIKE '%ead%'
          OR fip.title IN ('CEO', 'COO', 'CTO', 'CFO')
          OR fip.title ILIKE '%anaging%'
          OR fip.title ILIKE '%hairman%'
          OR fip.title ILIKE '%resident%'
      )
      AND f.FirmID = :firm_id

    UNION ALL

    -- Branch 3: Firm3Name career entry
    SELECT
        f.FirmID,
        COALESCE(fip.StartIndustryYr, fip.Firm1StartYr, fip.Firm2StartYr, fip.Firm3StartYr, fip.StartFirmYr) AS StartIndustryYr,
        fip.EffectiveTerminationDate,
        fip.Firm3Name AS company,
        fip.InvestmentProfessionalID,
        CONCAT(fip.FirstName, ' ', fip.LastName) AS name,
        fip.Firm3Title AS title,
        CAST(CONCAT(fip.Firm3StartYr, '-01-01') AS date) AS start
    FROM FirmInvestmentProfessionals fip
    INNER JOIN Firm f ON f.FirmID = fip.FirmID
    WHERE fip.Firm3Name IS NOT NULL
      AND fip.Firm3StartYr IS NOT NULL
      AND fip.LastName IS NOT NULL
      AND (
          fip.title ILIKE '%Chief%'
          OR fip.title ILIKE '%ead%'
          OR fip.title IN ('CEO', 'COO', 'CTO', 'CFO')
          OR fip.title ILIKE '%anaging%'
          OR fip.title ILIKE '%hairman%'
          OR fip.title ILIKE '%resident%'
      )
      AND f.FirmID = :firm_id

    UNION ALL

    -- Branch 4: FirmLegal (current firm) career entry
    SELECT
        f.FirmID,
        COALESCE(fip.StartIndustryYr, fip.Firm1StartYr, fip.Firm2StartYr, fip.Firm3StartYr, fip.StartFirmYr) AS StartIndustryYr,
        fip.EffectiveTerminationDate,
        f.FirmLegal AS company,
        fip.InvestmentProfessionalID,
        CONCAT(fip.FirstName, ' ', fip.LastName) AS name,
        fip.title AS title,
        CAST(CONCAT(fip.StartFirmYr, '-01-01') AS date) AS start
    FROM FirmInvestmentProfessionals fip
    INNER JOIN Firm f ON f.FirmID = fip.FirmID
    WHERE fip.StartFirmYr IS NOT NULL
      AND (
          fip.title ILIKE '%Chief%'
          OR fip.title ILIKE '%ead%'
          OR fip.title IN ('CEO', 'COO', 'CTO', 'CFO')
          OR fip.title ILIKE '%anaging%'
          OR fip.title ILIKE '%hairman%'
          OR fip.title ILIKE '%resident%'
      )
      AND f.FirmID = :firm_id
),

RankedRows AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY FirmID, company, InvestmentProfessionalID, start
            ORDER BY start
        ) AS RowNum
    FROM base
),

prepared AS (
    SELECT
        FirmID,
        StartIndustryYr,
        company,
        InvestmentProfessionalID,
        name,
        title,
        start,
        COALESCE(
            LEAD(start) OVER (
                PARTITION BY FirmID, InvestmentProfessionalID
                ORDER BY start
            ),
            CAST(EffectiveTerminationDate AS date),
            CAST(NOW() AS date)
        ) AS end_date
    FROM (
        SELECT *
        FROM RankedRows
        WHERE RowNum = 1
    ) a
),

FirstExperience AS (
    SELECT
        FirmID,
        InvestmentProfessionalID,
        name,
        MIN(start) AS first_experience_start,
        CAST(CONCAT(StartIndustryYr, '-01-01') AS date) AS StartIndustryYr
    FROM prepared
    GROUP BY FirmID, StartIndustryYr, InvestmentProfessionalID, name
),

RowsToAdd AS (
    SELECT
        FirmID,
        'No Information' AS company,
        InvestmentProfessionalID,
        name,
        'No Information' AS title,
        CAST(StartIndustryYr AS date) AS start,
        first_experience_start AS end_date,
        EXTRACT(YEAR FROM AGE(
            first_experience_start,
            CASE
                WHEN CAST(StartIndustryYr AS date) < '1990-01-01' THEN '1990-01-01'::date
                ELSE CAST(StartIndustryYr AS date)
            END
        )) AS experience
    FROM FirstExperience
    WHERE StartIndustryYr < first_experience_start
),

all_exper AS (
    SELECT
        FirmID,
        company,
        InvestmentProfessionalID,
        name,
        title,
        start,
        end_date,
        EXTRACT(YEAR FROM AGE(
            end_date,
            CASE
                WHEN start < '1990-01-01' THEN '1990-01-01'::date
                ELSE start
            END
        )) AS experience
    FROM prepared

    UNION ALL

    SELECT *
    FROM RowsToAdd
),

before_filter AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY FirmID, InvestmentProfessionalID ORDER BY start DESC) AS PersonIndex,
        ROW_NUMBER() OVER (PARTITION BY FirmID, InvestmentProfessionalID ORDER BY start ASC)  AS ExperienceIndex,
        CASE
            WHEN end_date = CAST(NOW() AS date) THEN 'N/A'
            ELSE CAST(DATE_PART('year', end_date) AS varchar)
        END AS end_company
    FROM all_exper
),

experience AS (
    SELECT
        FirmID,
        CONCAT(PersonIndex, ' ', company) AS company,
        InvestmentProfessionalID,
        name,
        title,
        start,
        end_date,
        experience,
        end_company
    FROM before_filter

    UNION ALL

    -- No experience before 1990
    SELECT
        FirmID,
        '99 LEFT'                                           AS company,
        InvestmentProfessionalID,
        name,
        title,
        '1990-01-01'                                        AS start,
        start                                               AS end_date,
        EXTRACT(YEAR FROM AGE(start, '1990-01-01'::date))   AS experience,
        NULL                                                AS end_company
    FROM before_filter
    WHERE start > '1990-01-01'
      AND ExperienceIndex = 1

    UNION ALL

    -- Left company
    SELECT
        FirmID,
        '0 LEFT'                                                    AS company,
        InvestmentProfessionalID,
        name,
        title,
        end_date                                                    AS start,
        CAST(NOW() AS date)                                         AS end_date,
        EXTRACT(YEAR FROM AGE(CAST(NOW() AS date), end_date))       AS experience,
        NULL                                                        AS end_company
    FROM before_filter
    WHERE before_filter.end_company IS NOT NULL
)

SELECT *
FROM (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY FirmID, name ORDER BY InvestmentProfessionalID) AS personInd
    FROM experience
) a
WHERE personInd = 1
ORDER BY InvestmentProfessionalID, start ASC
