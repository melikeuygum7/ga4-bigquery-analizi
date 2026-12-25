WITH session_landing_pages AS (
    -- Her oturumun ilk sayfa görüntülemesini (açılış sayfasını) bulma
    SELECT 
        user_pseudo_id,
        (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id') AS session_id,
        -- event_params içerisinden page_location veya page_path değerini çekme
        (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'page_location') AS page_location,
        ROW_NUMBER() OVER (
            PARTITION BY user_pseudo_id, (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id')
…GROUP BY 
    page_path
ORDER BY 
    user_sessions_count DESC;
    