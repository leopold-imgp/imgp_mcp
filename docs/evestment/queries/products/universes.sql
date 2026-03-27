-- Spec 022 — Universe Performance Page
-- Returns the distinct list of universe names from perf_and_ranks.
-- Used to populate the universe <select> dropdown on the Universe Performance page.
-- Tier A: cached weekly (data only refreshes Friday night).

SELECT DISTINCT universename
FROM perf_and_ranks
WHERE universename IS NOT NULL
ORDER BY universename
