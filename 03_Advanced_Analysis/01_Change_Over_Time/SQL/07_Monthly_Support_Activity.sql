/*
===============================================================================
Analysis: Monthly Customer Support Activity & Severity Mix
===============================================================================

How do customer support ticket volume, severity distribution, resolution speed,
escalations, and customer satisfaction evolve month over month?

Key Metrics:
- Total Support Tickets & Distinct Accounts Raising Tickets
- Ticket Volume & Share (%) by Priority (Urgent, High, Medium, Low)
- Escalated Tickets & Escalation Rate (%)
- Average Resolution Time (Hours) & First Response Time (Minutes)
- Average Customer Satisfaction Score (CSAT)
- MoM Ticket Volume Change (%)
===============================================================================
 */
CREATE OR REPLACE VIEW
    reporting.vw_monthly_support_activity AS (
        WITH
            submitted_date_cleanup AS (
                SELECT
                    ticket_id,
                    account_id,
                    LOWER(TRIM(priority)) AS priority_clean,
                    resolution_time_hours::NUMERIC AS resolution_time_hours,
                    first_response_time_minutes::NUMERIC AS first_response_time_minutes,
                    satisfaction_score::NUMERIC AS satisfaction_score,
                    COALESCE(escalation_flag, FALSE) AS is_escalated,
                    MAKE_DATE(
                        EXTRACT(
                            DAY
                            FROM
                                submitted_at
                        )::INT + 2000,
                        EXTRACT(
                            MONTH
                            FROM
                                submitted_at
                        )::INT,
                        EXTRACT(
                            YEAR
                            FROM
                                submitted_at
                        )::INT
                    ) AS submitted_date
                FROM
                    analytics.fact_support_tickets
                WHERE
                    submitted_at IS NOT NULL
            ),
            tickets_aggregation AS (
                SELECT
                    d.month_start,
                    COUNT(sdc.ticket_id) AS total_support_tickets,
                    COUNT(DISTINCT sdc.account_id) AS accounts_with_tickets,
                    -- Priority counts
                    COUNT(sdc.ticket_id) FILTER (
                        WHERE
                            sdc.priority_clean = 'urgent'
                    ) AS urgent_severity_tickets,
                    COUNT(sdc.ticket_id) FILTER (
                        WHERE
                            sdc.priority_clean = 'high'
                    ) AS high_severity_tickets,
                    COUNT(sdc.ticket_id) FILTER (
                        WHERE
                            sdc.priority_clean = 'medium'
                    ) AS medium_severity_tickets,
                    COUNT(sdc.ticket_id) FILTER (
                        WHERE
                            sdc.priority_clean = 'low'
                    ) AS low_severity_tickets,
                    -- Operational & quality metrics
                    COUNT(sdc.ticket_id) FILTER (
                        WHERE
                            sdc.is_escalated
                    ) AS escalated_tickets,
                    ROUND(AVG(sdc.resolution_time_hours), 2) AS avg_resolution_hours,
                    ROUND(AVG(sdc.first_response_time_minutes), 2) AS avg_first_response_mins,
                    ROUND(AVG(sdc.satisfaction_score), 2) AS avg_satisfaction_score
                FROM
                    analytics.dim_dates d
                    LEFT JOIN submitted_date_cleanup sdc ON sdc.submitted_date >= d.month_start
                    AND sdc.submitted_date <= d.month_end
                GROUP BY
                    d.month_start
            )
        SELECT
            month_start,
            total_support_tickets,
            accounts_with_tickets,
            -- Priority counts
            urgent_severity_tickets,
            high_severity_tickets,
            medium_severity_tickets,
            low_severity_tickets,
            -- Priority shares (formatted as 0.0000 for native % formatting in Power BI)
            ROUND(
                urgent_severity_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
                4
            ) AS urgent_tickets_pct,
            ROUND(
                high_severity_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
                4
            ) AS high_tickets_pct,
            ROUND(
                medium_severity_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
                4
            ) AS medium_tickets_pct,
            ROUND(
                low_severity_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
                4
            ) AS low_tickets_pct,
            -- Escalation & SLA metrics
            escalated_tickets,
            ROUND(
                escalated_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
                4
            ) AS escalation_rate_pct,
            avg_resolution_hours,
            avg_first_response_mins,
            avg_satisfaction_score,
            -- MoM ticket growth
            ROUND(
                (
                    total_support_tickets - LAG(total_support_tickets) OVER (
                        ORDER BY
                            month_start
                    )
                )::NUMERIC / NULLIF(
                    LAG(total_support_tickets) OVER (
                        ORDER BY
                            month_start
                    ),
                    0
                ),
                4
            ) AS mom_ticket_change_pct
        FROM
            tickets_aggregation
        ORDER BY
            month_start
    );