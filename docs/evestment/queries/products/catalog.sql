-- Product catalog for a firm: active products with universe selection and latest AUM.
--
-- Universe-selection algorithm (must match aum_history.sql exactly):
--   Alternatives / Hedge Funds: MIN(sequence) WHERE universeGranularityLevel = 5
--   All others:                 MAX(sequence) across all granularity levels
--   Combine via COALESCE(filtered.max_seq, allproducts.max_seq)
--
-- Latest AUM: most recent month with CurrencyId = 1 (USD) per product.
-- Filter: ProductStatus = 'Active', FirmID = :firm_id

WITH get_universe_seq AS (
    SELECT
        p.productid,
        COALESCE(filtered.max_seq, allproducts.max_seq) AS max_sequence
    FROM products p
    LEFT JOIN (
        SELECT p_1.productid, MIN(u.sequence) AS max_seq
        FROM products p_1
        LEFT JOIN universedetails ud ON p_1.productid = ud.productid
        LEFT JOIN universes u ON u.universeid = ud.universeid
        WHERE u.universegranularitylevel = 5
          AND p_1.assetclass::text = ANY(ARRAY['Alternatives'::text, 'Hedge Funds'::text])
        GROUP BY p_1.productid
    ) filtered ON p.productid = filtered.productid
    LEFT JOIN (
        SELECT p_1.productid, MAX(u.sequence) AS max_seq
        FROM products p_1
        LEFT JOIN universedetails ud ON p_1.productid = ud.productid
        LEFT JOIN universes u ON u.universeid = ud.universeid
        GROUP BY p_1.productid
    ) allproducts ON p.productid = allproducts.productid
),

get_universe_product AS (
    SELECT gq.productid, u.universename, u.universeid, u.sequence
    FROM get_universe_seq gq
    LEFT JOIN universedetails ud ON gq.productid = ud.productid
    JOIN universes u ON u.universeid = ud.universeid AND u.sequence = gq.max_sequence
),

latest_aum_date AS (
    SELECT productid, MAX(MAKE_DATE(year, month, 1)) AS aum_date
    FROM ProductAssetsAndAcctsSummary
    WHERE currencyid = 1
    GROUP BY productid
)

SELECT
    p.firmid,
    p.productid,
    p.productname,
    p.ProductInceptionDate,
    p.assetclass,
    gu.universeid,
    gu.universename,
    gu.sequence,
    a.TotalTotalAssets AS latest_aum,
    la.aum_date
FROM products p
JOIN firm f ON f.firmid = p.firmid
LEFT JOIN get_universe_product gu ON gu.productid = p.productid
LEFT JOIN latest_aum_date la ON la.productid = p.productid
LEFT JOIN ProductAssetsAndAcctsSummary a
    ON a.productid = p.productid
    AND MAKE_DATE(a.year, a.month, 1) = la.aum_date
    AND a.currencyid = 1
WHERE p.ProductStatus = 'Active'
  AND f.firmid = :firm_id
ORDER BY p.productname
