/*
===============================================================================
Analysis: Monthly Account SignUps & Seat Footprint
===============================================================================

How do new account registrations and their initial seat allocations evolve over time?

Key Metrics:
- New Account SignUps
- Total Initial Seats
- Average Initial Seats per Account
===============================================================================
 */
CREATE OR REPLACE VIEW
    reporting.vw_monthly_account_seat_footprint AS (
        WITH
            new_accounts_aggregations AS (
                SELECT
                    d.month_start,
                    COUNT(DISTINCT a.account_id) AS new_account_signups,
                    COALESCE(SUM(a.initial_seats), 0) AS total_initial_seats
                FROM
                    analytics.dim_dates d
                    -- get the accounts whose have the signup_date between the month start and the month end ( 01-mm => signup_date => 31/mm)
                    LEFT JOIN analytics.dim_accounts a ON a.signup_date >= d.month_start
                    AND a.signup_date <= d.month_end
                GROUP BY
                    d.month_start
            )
        SELECT
            month_start,
            new_account_signups,
            total_initial_seats,
            -- Calculate the Average Initial Seats Per Account 
            ROUND(
                total_initial_seats::NUMERIC / NULLIF(new_account_signups, 0),
                2
            ) AS avg_initial_seats_per_account,
            ROUND(
                (
                    new_account_signups - LAG(new_account_signups) OVER (
                        ORDER BY
                            month_start
                    )
                )::NUMERIC / NULLIF(
                    LAG(new_account_signups) OVER (
                        ORDER BY
                            month_start
                    ),
                    0
                ),
                4
            ) AS mom_signup_change_pct
        FROM
            new_accounts_aggregations
        ORDER BY
            month_start
    );