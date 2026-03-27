-- Performance & rankings from the perf_and_ranks view.
--
-- All view columns plus three computed outperformance columns:
--   outperf_y1  = y1 - y1_bench
--   outperf_y3  = y3_annualized - y3_annualized_bench
--   outperf_y5  = y5_annualized - y5_annualized_bench
-- Filter: FirmID = :firm_id

SELECT
    *,
    ROUND((y1 - y1_bench)::numeric, 2)                        AS outperf_y1,
    ROUND((y3_annualized - y3_annualized_bench)::numeric, 2)  AS outperf_y3,
    ROUND((y5_annualized - y5_annualized_bench)::numeric, 2)  AS outperf_y5
FROM perf_and_ranks
WHERE FirmID = :firm_id
