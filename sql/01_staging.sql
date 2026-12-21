-- 01_staging.sql — typed staging views over the raw CSV exports
CREATE OR REPLACE VIEW stg_orders AS
SELECT order_id, user_id, CAST(order_ts AS TIMESTAMP) AS order_ts, CAST(order_ts AS DATE) AS order_date,
       revenue, customer_type
FROM read_csv_auto('data/orders.csv');

CREATE OR REPLACE VIEW stg_touchpoints AS
SELECT session_id, user_id, CAST(session_ts AS TIMESTAMP) AS session_ts, channel, platform,
       NULLIF(campaign_name, '') AS campaign_name,
       channel IN ('Paid Search - Brand', 'Paid Search - Non-Brand', 'Shopping / PMax',
                   'Paid Social - Prospecting', 'Paid Social - Retargeting', 'TikTok - Prospecting') AS is_paid
FROM read_csv_auto('data/touchpoints.csv');

CREATE OR REPLACE VIEW stg_ad_spend AS
SELECT CAST(date AS DATE) AS spend_date, platform, campaign_name, channel, impressions, clicks, spend,
       platform_conversions, platform_conversion_value
FROM read_csv_auto('data/ad_spend_daily.csv');
