-- Multi-year AUM history per product (USD only), trailing 10 years.
--
-- Universe-selection algorithm (identical to catalog.sql):
--   Alternatives / Hedge Funds: MIN(sequence) WHERE universeGranularityLevel = 5
--   All others:                 MAX(sequence) across all granularity levels
--
-- Year selection:
--   Prior years: December (month = 12) snapshot
--   Current year: latest available month per product
--
-- Filter: ProductStatus = 'Active', CurrencyCode = 'USD', FirmID = :firm_id

WITH latest_month_per_product AS (
    SELECT productid, MAX(month) AS max_month
    FROM ProductAssetsAndAcctsSummary
    WHERE year = EXTRACT(YEAR FROM CURRENT_DATE)
    GROUP BY productid
),

get_universe_seq AS (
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
    SELECT gq.productid, u.universename, u.universeid
    FROM get_universe_seq gq
    LEFT JOIN universedetails ud ON gq.productid = ud.productid
    JOIN universes u ON u.universeid = ud.universeid AND u.sequence = gq.max_sequence
),

preselect AS (
    SELECT
        a.year AS aum_date,
        p.CurrencyCode,
        p.ProductID,
        p.firmid,
        a.TotalTotalAssets
    FROM Products p
    JOIN Firm f ON f.FirmID = p.FirmID
    LEFT JOIN Currency c ON c.CurrencyCode = p.CurrencyCode
    LEFT JOIN ProductAssetsAndAcctsSummary a ON a.ProductId = p.ProductID AND a.CurrencyId = c.CurrencyId
    LEFT JOIN latest_month_per_product lmp ON p.productid = lmp.productid
    WHERE (
        (a.year < EXTRACT(YEAR FROM CURRENT_DATE) AND a.month = 12)
        OR
        (a.year = EXTRACT(YEAR FROM CURRENT_DATE) AND a.month = lmp.max_month)
    )
    AND a.year >= EXTRACT(YEAR FROM CURRENT_DATE) - 10
    AND p.ProductStatus = 'Active'
    AND p.CurrencyCode = 'USD'
    AND f.FirmID = :firm_id
)

SELECT p.*, pu.universename
FROM preselect p
LEFT JOIN get_universe_product pu ON pu.productid = p.productid
ORDER BY p.productid, p.aum_date
