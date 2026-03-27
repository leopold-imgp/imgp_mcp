-- Universe-level performance query.
-- Returns all products from perf_and_ranks for a given universe name.
-- Filtered by universename (required) and grossornet (required).
--
-- value_date filtering is intentionally omitted: the endpoint returns all
-- available dates for the universe + G/N combination; the frontend filters
-- to a specific date locally. This avoids asyncpg type-ambiguity issues
-- with NULL parameters and keeps the response cacheable per-universe.
--
-- Used by:
--   GET /api/products/universe-performance   (Spec 021 — Peers Analysis; Spec 022 — Universe Performance Page)
--
-- No FirmID filter — intentionally returns all firms in the universe.
--
-- Response shape per row: all perf_and_ranks columns plus firmname, outperf_y1,
--   outperf_y3, outperf_y5, aum_bn.
--
-- outperf_y*: excess return vs benchmark (y - bench), rounded to 2 dp.
-- aum_bn: totaltotalassets divided by 1000 (USD billions), rounded to 3 dp.
-- Explicit ::numeric casts are required because the perf_and_ranks view stores
-- return columns as double precision; ROUND(double precision, n) does not exist
-- in PostgreSQL — only ROUND(numeric, n).

SELECT
    pr.*,
    f.FirmLegal                                                          AS firmname,
    ROUND(pr.y1::numeric - pr.y1_bench::numeric, 2)                     AS outperf_y1,
    ROUND(pr.y3_annualized::numeric - pr.y3_annualized_bench::numeric, 2) AS outperf_y3,
    ROUND(pr.y5_annualized::numeric - pr.y5_annualized_bench::numeric, 2) AS outperf_y5,
    ROUND((pr.totaltotalassets / 1000.0)::numeric, 3)                   AS aum_bn
FROM perf_and_ranks pr
JOIN Firm f ON f.FirmID = pr.FirmID
WHERE pr.universename = :universename
  AND pr.grossornet    = :grossornet
ORDER BY f.FirmLegal, pr.productname
