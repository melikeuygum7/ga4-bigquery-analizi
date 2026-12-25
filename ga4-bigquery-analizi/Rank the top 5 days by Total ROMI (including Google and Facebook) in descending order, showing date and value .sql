-- Google + Facebook toplaminda ROMI'si en yuksek 5 gun
-- ROMI (%) = (value - spend) / spend * 100
WITH all_ads AS (
    SELECT ad_date::date AS ad_date,
           spend::numeric AS spend,
           value::numeric AS value
    FROM public.facebook_ads_basic_daily
    UNION ALL
    SELECT ad_date::date AS ad_date,
           spend::numeric AS spend,
           value::numeric AS value
    FROM public.google_ads_basic_daily
),
daily_totals AS (
    SELECT
        ad_date,
        SUM(spend) AS total_spend,
        SUM(value) AS total_value
    FROM all_ads
    GROUP BY ad_date
)
SELECT
    ad_date,
    ROUND(((total_value - total_spend) / NULLIF(total_spend, 0)) * 100, 2) AS romi_percent
FROM daily_totals
WHERE total_spend > 0
ORDER BY romi_percent DESC, ad_date DESC
LIMIT 5;
