WITH facebook_daily_spend AS (
    SELECT
        ad_date,
        SUM(spend) AS daily_spend
    FROM public.facebook_ads_basic_daily
    GROUP BY ad_date
),
google_daily_spend AS (
    SELECT
        ad_date,
        SUM(spend) AS daily_spend
    FROM public.google_ads_basic_daily
    GROUP BY ad_date
),
facebook_stats AS (
    SELECT
        'Facebook'::TEXT AS media_source,
        ROUND(AVG(daily_spend)::NUMERIC, 2) AS avg_daily_spend,
        ROUND(MAX(daily_spend)::NUMERIC, 2) AS max_daily_spend,
        ROUND(MIN(daily_spend)::NUMERIC, 2) AS min_daily_spend,
        COUNT(*) AS days_count
    FROM facebook_daily_spend
),
google_stats AS (
    SELECT
        'Google'::TEXT AS media_source,
        ROUND(AVG(daily_spend)::NUMERIC, 2) AS avg_daily_spend,
        ROUND(MAX(daily_spend)::NUMERIC, 2) AS max_daily_spend,
        ROUND(MIN(daily_spend)::NUMERIC, 2) AS min_daily_spend,
        COUNT(*) AS days_count
    FROM google_daily_spend
)
SELECT * FROM facebook_stats
UNION ALL
SELECT * FROM google_stats
ORDER BY media_source;
