-- Firm narrative text from eVestment FirmNarratives table.
-- Ported from pbi/FirmNarratives.sql (eVestment-only version).
-- imdb fields returned as explicit NULL for stable response shape.
--
-- Returns 0 rows if the firm has no FirmNarratives entry — router
-- handles this as {"data": null}, NOT a 404.
--
-- Parameter: :firm_id (eVestment FirmID integer)

SELECT
    fn.FirmBackground               AS firm_background,
    fn.FirmCommentary               AS firm_commentary,
    fn.CommentaryShort              AS commentary_short,
    fn.AccountTurnoverDisclosure    AS account_turnover_disclosure,
    fn.SoftDollarPolicy             AS soft_dollar_policy,

    -- Deferred: requires imdb connectivity
    NULL::TEXT                      AS analyst_commentary,
    NULL::TEXT                      AS company_background_imdb

FROM FirmNarratives fn
WHERE fn.FirmID = :firm_id
