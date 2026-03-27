-- Historical ownership snapshots (eVestment only)
-- Returns all FirmOwnership records for a given firm in chronological order.
-- Uses LEFT JOIN from Firm so the router can detect a firm with no history
-- (rows where year IS NULL) and return {"data": []}.
-- snapshot_date is serialized to ISO string by the router.
--
-- Parameters: :firm_id (eVestment integer FirmID)

SELECT
    f.firmid                            AS evestment_id,
    fo.year,
    fo.month,
    MAKE_DATE(fo.year, fo.month, 1)     AS snapshot_date,
    fo.pctemployeeowned,
    fo.pctprivateequityowned,
    fo.pctpubliclyheld,
    fo.pctfamilyowned,
    fo.pctgovernmentowned,
    fo.pctparentowned,
    fo.pctjointventureowned,
    fo.pctotherownership
FROM Firm f
LEFT JOIN FirmOwnership fo ON fo.firmid = f.firmid
WHERE f.firmid = :firm_id
ORDER BY fo.year ASC, fo.month ASC
