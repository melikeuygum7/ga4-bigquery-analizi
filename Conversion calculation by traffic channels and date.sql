WITH session_events AS (
    SELECT 
        -- event_timestamp milisaniye/mikrosaniye değerinden event_date (YYYYMMDD veya DATE) oluşturma
        PARSE_DATE('%Y%m%d', event_date) AS event_date,
        COALESCE(traffic_source.source, '(direct)') AS source,
        COALESCE(traffic_source.medium, '(none)') AS medium,
        COALESCE(traffic_source.name, '(not set)') AS campaign,
        user_pseudo_id,
        (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id') AS session_id,
        event_name
    FROM 
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
    WHERE 
        -- İsteğe bağlı olarak tarih aralığı filtreleyebilirsin (örn: 2021 yılı)
        _TABLE_SUFFIX BETWEEN '20210101' AND '20211231'
),
session_aggregates AS (
    SELECT 
        event_date,
        source,
        medium,
        campaign,
        user_pseudo_id,
        session_id,
        -- Oturum bazlı event bayrakları (Her oturumda ilgili event'in gerçekleşip gerçekleşmediği)
        MAX(CASE WHEN event_name = 'session_start' THEN 1 ELSE 0 END) AS has_session_start,
        MAX(CASE WHEN event_name = 'add_to_cart' THEN 1 ELSE 0 END) AS has_add_to_cart,
        MAX(CASE WHEN event_name = 'begin_checkout' THEN 1 ELSE 0 END) AS has_checkout,
        MAX(CASE WHEN event_name = 'purchase' THEN 1 ELSE 0 END) AS has_purchase
    FROM session_events
    WHERE session_id IS NOT NULL
    GROUP BY 1, 2, 3, 4, 5, 6
)
SELECT 
    event_date,
    source,
    medium,
    campaign,
    -- session_start içeren toplam oturum sayısı (user_pseudo_id + session_id kombinasyonu)
    COUNT(DISTINCT CONCAT(user_pseudo_id, '_', CAST(session_id AS STRING))) AS user_sessions_count,
    -- Sepete ekleme yapılan oturum sayısı
    SUM(has_add_to_cart) AS visit_to_cart,
    -- Ödeme adımına başlanan oturum sayısı
    SUM(has_checkout) AS visit_to_checkout,
    -- Satın alma ile sonuçlanan oturum sayısı
    SUM(has_purchase) AS visit_to_purchase
FROM session_aggregates
WHERE has_session_start = 1 -- Yalnızca session_start içeren oturumlar dikkate alınır
GROUP BY 
    event_date,
    source,
    medium,
    campaign
ORDER BY 
    event_date DESC,
    user_sessions_count DESC;
    