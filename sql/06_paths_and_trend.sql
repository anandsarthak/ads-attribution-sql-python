-- 06_paths_and_trend.sql — journey shape and weekly efficiency
CREATE OR REPLACE TABLE path_summary AS
SELECT path_length, COUNT(*) AS orders, SUM(revenue) AS revenue
FROM (SELECT DISTINCT order_id, path_length, revenue FROM journeys)
GROUP BY ALL ORDER BY path_length;

CREATE OR REPLACE TABLE top_paths AS
WITH p AS (
    SELECT order_id, string_agg(channel, ' → ' ORDER BY touch_seq) AS path
    FROM journeys GROUP BY order_id
)
SELECT path, COUNT(*) AS orders FROM p GROUP BY path ORDER BY orders DESC LIMIT 10;

CREATE OR REPLACE TABLE weekly_efficiency AS
WITH s AS (SELECT date_trunc('week', spend_date) AS week, SUM(spend) AS spend FROM stg_ad_spend GROUP BY ALL),
     r AS (SELECT date_trunc('week', order_ts) AS week, SUM(revenue_credit) AS paid_revenue
           FROM attribution WHERE model = 'Position-based (40/20/40)' AND is_paid GROUP BY ALL),
     t AS (SELECT date_trunc('week', order_ts) AS week, SUM(revenue) AS total_revenue FROM stg_orders GROUP BY ALL)
SELECT CAST(s.week AS DATE) AS week, s.spend, r.paid_revenue, t.total_revenue,
       r.paid_revenue / s.spend AS paid_roas, t.total_revenue / s.spend AS mer
FROM s JOIN r USING (week) JOIN t USING (week) ORDER BY week;
