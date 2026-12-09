/*
===============================================================================
Analysis: Monthly Product Feature Usage
===============================================================================

How do overall product usage volume, active subscription reach, and engagement intensity evolve month over month?

Key Metrics:
- Total Feature Usage Events
- Total Feature Usage seconds
- Active Subscriptions
- Active Features Used
- Avg Events Per Active Subscription
- MoM Usage Change Pct
===============================================================================
 */
-- CREATE OR REPLACE VIEW
--     reporting.vw_monthly_feature_usage AS (
WITH
    monthly_usage AS (
        SELECT
            d.month_start,
            COALESCE(SUM(f.usage_count), 0) AS total_usage_events,
            COUNT(DISTINCT f.subscription_id) AS active_subscriptions,
            COUNT(DISTINCT f.feature_name) AS active_features_used,
            COALESCE(SUM(f.usage_duration_secs), 0) AS total_usage_seconds
        FROM
            analytics.dim_dates d
            LEFT JOIN analytics.fact_feature_usage f ON f.usage_date >= d.month_start
            AND f.usage_date <= d.month_end
        GROUP BY
            d.month_start
    )
SELECT
    month_start,
    total_usage_events,
    active_subscriptions,
    active_features_used,
    ROUND(
        total_usage_events::NUMERIC / NULLIF(active_subscriptions, 0),
        2
    ) AS avg_events_per_active_sub,
    ROUND(
        (
            total_usage_events - LAG(total_usage_events) OVER (
                ORDER BY
                    month_start
            )
        )::NUMERIC / NULLIF(
            LAG(total_usage_events) OVER (
                ORDER BY
                    month_start
            ),
            0
        ),
        4
    ) AS mom_usage_change_pct
FROM
    monthly_usage
ORDER BY
    month_start
    -- );