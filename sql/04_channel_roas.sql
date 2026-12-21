-- 04_channel_roas.sql — spend, attributed revenue, ROAS and CAC by channel for every model
CREATE OR REPLACE TABLE channel_roas AS
WITH credit AS (
    SELECT model, channel, SUM(revenue_credit) AS attributed_revenue, SUM(new_customer_credit) AS attributed_new_customers
    FROM attribution GROUP BY ALL
),
spend AS (SELECT channel, SUM(spend) AS spend, SUM(clicks) AS clicks FROM stg_ad_spend GROUP BY ALL)
SELECT c.model, c.channel, COALESCE(s.spend, 0) AS spend, c.attributed_revenue, c.attributed_new_customers,
       c.attributed_revenue / NULLIF(s.spend, 0)          AS roas,
       s.spend / NULLIF(c.attributed_new_customers, 0)    AS cac
FROM credit c LEFT JOIN spend s USING (channel)
ORDER BY c.model, spend DESC;
