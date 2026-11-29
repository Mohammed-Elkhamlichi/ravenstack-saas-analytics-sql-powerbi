/*
===============================================================================
Analysis: Monthly Product Feature Usage
===============================================================================

How does product usage evolve over time, and which features generate the highest engagement across active subscriptions?

Key Metrics:
- Total Feature Usage
- Active Subscriptions Using Features
- Usage by Feature
- Average Usage Per Subscription
===============================================================================
 */
WITH
    feature_usage_aggregations AS (
        SELECT
            d.month_start,
            f.feature_name,
            COALESCE(SUM(f.usage_count), 0) AS total_feature_usage,
            COUNT(DISTINCT f.subscription_id) AS subscriptions_using_feature
        FROM
            analytics.dim_dates d
            LEFT JOIN analytics.fact_feature_usage f ON f.usage_date >= d.month_start
            AND f.usage_date <= d.month_end
        GROUP BY
            d.month_start,
            f.feature_name
    )
SELECT
    month_start,
    feature_name,
    total_feature_usage,
    subscriptions_using_feature,
    -- The Average Feature Usage Per Subscription
    ROUND(
        total_feature_usage::NUMERIC / NULLIF(subscriptions_using_feature, 0),
        2
    ) AS average_feature_usage_per_subscription
FROM
    feature_usage_aggregations
ORDER BY
    month_start,
    feature_name;