-- Firm contact, address, and data freshness for a single firm.
-- Ported from pbi/Firm.sql with parameter renamed to :firm_id,
-- ORDER BY removed (single-row query), and last_refresh_date added inline.
--
-- Parameter: :firm_id (eVestment FirmID integer)

SELECT
    f.FirmTypeCode                                              AS firm_type_code,
    f.FirmTypeName                                              AS firm_type_name,
    f.FirmShort                                                 AS firm_short,
    f.FirmLegal                                                 AS firm_legal,
    f.FirmYearFounded                                           AS firm_year_founded,

    -- Combined address (address1 + optional address2)
    NULLIF(TRIM(CONCAT(
        COALESCE(f.firmaddress1, ''),
        CASE
            WHEN f.FirmAddress2 IS NOT NULL AND f.FirmAddress2 <> ''
            THEN ' ' || f.FirmAddress2
            ELSE ''
        END
    )), '')                                                     AS address,

    f.FirmCity                                                  AS city,
    f.FirmState                                                 AS state,
    f.FirmZip                                                   AS zip,
    f.FirmCountry                                               AS country,
    f.FirmWebsite                                               AS website,
    f.FirmPhone                                                 AS phone,
    f.FirmFax                                                   AS fax,
    f.FirmRegisteredInvestmentAdvisor                           AS ria,

    -- Marketing contact (first + last only; prefix/suffix omitted per spec)
    NULLIF(TRIM(CONCAT(f.MarketingFirst, ' ', f.MarketingLast)), '')
                                                                AS marketing_contact_name,
    f.MarketingDesignation                                      AS marketing_title,
    f.MarketingEmail                                            AS marketing_email,
    f.MarketingPhone                                            AS marketing_phone,

    -- Database contact
    NULLIF(TRIM(CONCAT(f.DatabaseFirst, ' ', f.DatabaseLast)), '')
                                                                AS database_contact_name,
    f.DatabaseDesignation                                       AS database_title,
    f.DatabaseEmail                                             AS database_email,
    f.DatabasePhone                                             AS database_phone,

    -- Data freshness: latest AUM date for this firm (scalar subquery)
    (
        SELECT MAX(MAKE_DATE(year, month, 1))
        FROM FirmAssetsAndAcctsSummary
        WHERE FirmID = :firm_id
          AND CurrencyId = 1
    )                                                           AS last_refresh_date

FROM Firm f
WHERE f.FirmID = :firm_id
