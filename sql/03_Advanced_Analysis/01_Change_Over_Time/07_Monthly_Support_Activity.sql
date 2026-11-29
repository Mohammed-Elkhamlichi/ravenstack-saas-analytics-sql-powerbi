/*
===============================================================================
Analysis: Monthly Customer Support Activity
===============================================================================

How does customer support demand evolve over time, particularly regarding
total ticket volume and high-severity issues?

Key Metrics:
- Total Support Tickets
- High-Severity Tickets
- Urgent Tickets
- Ticket Priority Distribution (%)
===============================================================================
 */
WITH
    submitted_date_cleanup AS (
        SELECT
            ticket_id,
            priority,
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
    ),
    tickets_aggregation AS (
        SELECT
            d.month_start,
            COUNT(sdc.ticket_id) AS total_support_tickets,
            COUNT(sdc.ticket_id) FILTER (
                WHERE
                    LOWER(TRIM(sdc.priority)) = 'urgent'
            ) AS urgent_tickets,
            COUNT(sdc.ticket_id) FILTER (
                WHERE
                    LOWER(TRIM(sdc.priority)) = 'high'
            ) AS high_severity_tickets,
            COUNT(sdc.ticket_id) FILTER (
                WHERE
                    LOWER(TRIM(sdc.priority)) = 'medium'
            ) AS medium_severity_tickets,
            COUNT(sdc.ticket_id) FILTER (
                WHERE
                    LOWER(TRIM(sdc.priority)) = 'low'
            ) AS low_severity_tickets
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
    urgent_tickets,
    high_severity_tickets,
    medium_severity_tickets,
    low_severity_tickets,
    ROUND(
        100.0 * urgent_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
        2
    ) AS urgent_tickets_distribution,
    ROUND(
        100.0 * high_severity_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
        2
    ) AS high_severity_tickets_distribution,
    ROUND(
        100.0 * medium_severity_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
        2
    ) AS medium_severity_tickets_distribution,
    ROUND(
        100.0 * low_severity_tickets::NUMERIC / NULLIF(total_support_tickets, 0),
        2
    ) AS low_severity_tickets_distribution
FROM
    tickets_aggregation
ORDER BY
    month_start;


SELECT
    LOWER(TRIM(priority)) AS priority,
    COUNT(*) AS ticket_count
FROM
    analytics.fact_support_tickets
GROUP BY
    LOWER(TRIM(priority))
ORDER BY
    ticket_count DESC;