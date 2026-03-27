-- Team roster per product for a firm (shared with Spec 007 People tab).
--
-- Preserves DENSE_RANK() dedup: takes the lowest InvestmentProfessionalID per
-- (FirmID, ProductID, Name) to handle duplicate professional records.
-- FullBiography is only populated for PrimaryPro = 'true' professionals (CASE statement).
-- PrimaryPro is returned as a string — the router converts it to boolean.
-- Filter: FirmID = :firm_id, LastName IS NOT NULL.

WITH scope AS (
    SELECT
        f.FirmID,
        p.ProductName,
        p.productid,
        fip.FirstName,
        fip.LastName,
        pip.PrimaryPro,
        fip.title,
        CASE WHEN pip.primarypro = 'true' THEN fip.FullBiography END AS FullBiography,
        fip.StartIndustryYr,
        fip.StartFirmYr,
        fip.EquityOwnership,
        fip.OwnershipRange,
        pip.KPBeginDate,
        pip.KPEndDate,
        fip.InvestmentProfessionalID,
        CONCAT(fip.FirstName, ' ', fip.LastName) AS name,
        fip.EffectiveTerminationDate,
        CASE WHEN fip.EffectiveTerminationDate IS NULL THEN 'Present' ELSE 'Left' END AS Status,
        (EXTRACT(YEAR FROM NOW()) - CAST(fip.StartFirmYr AS INTEGER))     AS exp_company,
        (EXTRACT(YEAR FROM NOW()) - CAST(fip.StartIndustryYr AS INTEGER)) AS exp_ind
    FROM firm f
    INNER JOIN Products p ON p.FirmID = f.FirmID
    LEFT JOIN FirmInvestmentProfessionals fip ON f.FirmID = fip.FirmID
    INNER JOIN ProductInvestmentProfessionals pip
        ON p.ProductID = pip.ProductId
       AND pip.InvestmentProfessionalId = fip.InvestmentProfessionalID
    WHERE fip.LastName IS NOT NULL
      AND f.FirmID = :firm_id
)

SELECT *
FROM (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY FirmID, ProductID, Name ORDER BY InvestmentProfessionalID) AS personInd
    FROM scope
) a
WHERE personInd = 1
ORDER BY productid, name
