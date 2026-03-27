-- Current ownership structure (eVestment only)
-- Returns the most recent FirmOwnership record for a given firm.
-- The imdb `comments` field is returned as NULL so the response shape
-- is stable when the imdb blend is added later.
--
-- Parameters: :firm_id (eVestment integer FirmID)

WITH last_date AS (
    SELECT MAX(MAKE_DATE(year, month, 1)) AS max_date, firmid
    FROM FirmOwnership
    GROUP BY firmid
)
SELECT
    fo.firmid                           AS evestment_id,
    NULL                                AS firm_id,         -- reserved for imdb blend
    'ev_' || fo.firmid                  AS mix_id,
    fo.pctemployeeowned,
    fo.pctfamilyowned,
    fo.pctgovernmentowned,
    fo.pctprivateequityowned,
    fo.pctpubliclyheld,
    fo.pctparentowned,
    fo.pctjointventureowned,
    fo.pctotherownership,
    fo.legalstructure,
    fo.legalstructureparent,
    fo.parentcompanyname,
    fo.numemployeeowned,
    fo.descriptionofotherowners,
    fo.pendingtransactions,
    fo.jointventures,
    fo.pctminorityowned,
    fo.pctafricanamericanowned,
    fo.pctasianowned,
    fo.pctwomenowned,
    fo.pctotherminorityowned,
    fo.pctfirmownedbyemployeesparent,
    fo.pctfirmownedbypublicparent,
    fo.pctfamilyownedparent,
    fo.pctgovernmentownedparent,
    fo.pctotherownedparent,
    fo.pctprivateequityownedparent,
    NULL                                AS comments         -- deferred: imdb dbownership.comments
FROM last_date
JOIN FirmOwnership fo
    ON fo.firmid = last_date.firmid
    AND MAKE_DATE(fo.year, fo.month, 1) = last_date.max_date
WHERE last_date.firmid = :firm_id
