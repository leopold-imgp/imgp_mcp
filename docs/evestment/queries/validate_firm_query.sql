
-- Query  : get_firm_by_identifier
-- Params : $firm_identifier (firmid or firmguid)

SELECT firmlegal, firmid, firmguid
FROM dbevestmentdev.public.firm
WHERE
    (firmid = $firm_identifier OR firmguid = $firm_identifier)
    AND firmstatus = 'Active'
LIMIT 1;