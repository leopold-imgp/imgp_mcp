-- Strategy narrative text per product for a firm.
--
-- Unpivots the 5 narrative columns from productnarratives into
-- (narrative_type, narrative_text) rows — one row per non-null narrative.
-- Firmid filter via JOIN to firm table.
-- Parameter: :firm_id (integer eVestment FirmID)

WITH base AS (
    SELECT
        pn.productid,
        pp.productname,
        pp.firmid,
        pn.buysell,
        pn.tradingexecution,
        pn.portfolioconstruction,
        pn.investmentstrategy,
        pn.screeningprocess
    FROM productnarratives pn
    JOIN products pp ON pn.productid = pp.productid
    JOIN firm f ON f.firmid = pp.firmid
    WHERE f.firmid = :firm_id
)

SELECT productid, productname, 'Buy/Sell'               AS narrative_type, buysell               AS narrative_text FROM base WHERE buysell               IS NOT NULL
UNION ALL
SELECT productid, productname, 'Trading Execution'      AS narrative_type, tradingexecution      AS narrative_text FROM base WHERE tradingexecution      IS NOT NULL
UNION ALL
SELECT productid, productname, 'Portfolio Construction' AS narrative_type, portfolioconstruction AS narrative_text FROM base WHERE portfolioconstruction IS NOT NULL
UNION ALL
SELECT productid, productname, 'Investment Strategy'    AS narrative_type, investmentstrategy    AS narrative_text FROM base WHERE investmentstrategy    IS NOT NULL
UNION ALL
SELECT productid, productname, 'Screening Process'      AS narrative_type, screeningprocess      AS narrative_text FROM base WHERE screeningprocess      IS NOT NULL

ORDER BY productid, narrative_type
