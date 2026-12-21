-- 05_platform_vs_actual.sql — what each ad platform claims vs what the position-based model gives it
CREATE OR REPLACE TABLE platform_vs_actual AS
WITH claimed AS (
    SELECT platform, SUM(spend) AS spend, SUM(platform_conversions) AS claimed_orders,
           SUM(platform_conversion_value) AS claimed_revenue
    FROM stg_ad_spend GROUP BY ALL
),
modeled AS (
    SELECT platform, SUM(revenue_credit) AS modeled_revenue
    FROM attribution WHERE model = 'Position-based (40/20/40)' GROUP BY ALL
)
SELECT c.platform, c.spend, c.claimed_orders, c.claimed_revenue, m.modeled_revenue,
       c.claimed_revenue / NULLIF(c.spend, 0)          AS platform_roas,
       m.modeled_revenue / NULLIF(c.spend, 0)          AS modeled_roas,
       c.claimed_revenue / NULLIF(m.modeled_revenue, 0) AS over_claim_ratio
FROM claimed c LEFT JOIN modeled m USING (platform)
ORDER BY c.spend DESC;
