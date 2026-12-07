/*
===============================================================================
Analysis: Monthly Subscription Cancellations & Lost Revenue
===============================================================================

How many subscriptions are cancelled each month, how many accounts experience cancellations, and how much recurring revenue is lost?

Key Metrics:
- cancelled Subscriptions
- accounts with cancellations
- Lost MRR
- Lost ARR
- Month-over-Month Change in Lost MRR (%)
===============================================================================
 */
CREATE OR REPLACE VIEW
    reporting.monthly_cancellations_lost_revenue AS (
            WITH
                subscription_aggregations AS (
                    SELECT
                        d.month_start,
                        COUNT(subscription_id) AS cancelled_subscriptions,
                        COUNT(DISTINCT account_id) AS accounts_with_cancellations,
                        COALESCE(SUM(mrr_amount), 0) AS lost_mrr,
                        COALESCE(SUM(arr_amount), 0) AS lost_arr
                    FROM
                        analytics.dim_dates d
                        -- subscription ends within the selected month
                        LEFT JOIN analytics.fact_subscriptions s ON s.end_date IS NOT NULL
                        AND s.end_date >= d.month_start
                        AND s.end_date <= d.month_end
                    GROUP BY
                        d.month_start
                )
            SELECT
                *,
                ROUND(
                    100.0 * (
                        lost_mrr - LAG(lost_mrr) OVER (
                            ORDER BY
                                month_start
                        )
                    ) / NULLIF(
                        LAG(lost_mrr) OVER (
                            ORDER BY
                                month_start
                        ),
                        0
                    ),
                    2
                ) AS mom_lost_mrr_change_pct
            FROM
                subscription_aggregations
            ORDER BY
                month_start
    );