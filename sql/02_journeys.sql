-- 02_journeys.sql — every touch in the 30-day lookback window before each order, numbered in path order
CREATE OR REPLACE TABLE journeys AS
WITH t AS (
    SELECT o.order_id, o.order_ts, o.revenue, o.customer_type,
           tp.session_id, tp.session_ts, tp.channel, tp.platform, tp.campaign_name, tp.is_paid,
           date_diff('minute', tp.session_ts, o.order_ts) / 1440.0 AS days_before_order
    FROM stg_orders o
    JOIN stg_touchpoints tp
      ON tp.user_id = o.user_id
     AND tp.session_ts <= o.order_ts
     AND tp.session_ts >= o.order_ts - INTERVAL 30 DAY
)
SELECT *,
       ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY session_ts)      AS touch_seq,
       COUNT(*)     OVER (PARTITION BY order_id)                          AS path_length
FROM t;
