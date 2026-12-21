-- 03_attribution.sql — revenue credit per touch under six attribution models (credits sum to order revenue)
CREATE OR REPLACE TABLE attribution AS
WITH base AS (
    SELECT j.*,
           -- last non-direct: the latest touch that is not Direct (fall back to last touch if the path is all Direct)
           MAX(CASE WHEN channel <> 'Direct' THEN touch_seq END) OVER (PARTITION BY order_id) AS last_non_direct_seq,
           POWER(2, -days_before_order / 7.0) AS decay_weight          -- 7-day half-life
    FROM journeys j
),
w AS (
    SELECT *,
        CASE WHEN touch_seq = 1 THEN 1.0 ELSE 0 END                                          AS w_first_touch,
        CASE WHEN touch_seq = path_length THEN 1.0 ELSE 0 END                                AS w_last_touch,
        CASE WHEN touch_seq = COALESCE(last_non_direct_seq, path_length) THEN 1.0 ELSE 0 END AS w_last_non_direct,
        1.0 / path_length                                                                    AS w_linear,
        CASE WHEN path_length = 1 THEN 1.0
             WHEN path_length = 2 THEN 0.5
             WHEN touch_seq IN (1, path_length) THEN 0.4
             ELSE 0.2 / (path_length - 2) END                                                AS w_position_based,
        decay_weight / SUM(decay_weight) OVER (PARTITION BY order_id)                        AS w_time_decay
    FROM base
)
SELECT order_id, order_ts, customer_type, session_id, channel, platform, campaign_name, is_paid, touch_seq, path_length, model,
       weight, weight * revenue AS revenue_credit, weight * CASE WHEN customer_type = 'New' THEN 1 ELSE 0 END AS new_customer_credit
FROM w
UNPIVOT (weight FOR model IN (w_first_touch AS 'First touch', w_last_touch AS 'Last touch', w_last_non_direct AS 'Last non-direct',
                              w_linear AS 'Linear', w_position_based AS 'Position-based (40/20/40)', w_time_decay AS 'Time decay (7-day)'));
