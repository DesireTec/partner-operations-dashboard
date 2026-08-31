-- Partner Operations Dashboard
-- Core partner performance metrics

/* =========================================================
   1. PARTNER PIPELINE & REVENUE
   ========================================================= */

SELECT
    p.partner_id,
    p.partner_name,
    p.partner_type,
    p.region,
    p.tier,
    p.status,

    COUNT(d.deal_id) AS total_deals,

    SUM(
        CASE
            WHEN d.deal_stage IN ('Proposal', 'Negotiation')
            THEN d.deal_value
            ELSE 0
        END
    ) AS open_pipeline,

    SUM(
        CASE
            WHEN d.deal_stage = 'Closed Won'
            THEN d.deal_value
            ELSE 0
        END
    ) AS closed_won_revenue

FROM partners p

LEFT JOIN deals d
    ON p.partner_id = d.partner_id

GROUP BY
    p.partner_id,
    p.partner_name,
    p.partner_type,
    p.region,
    p.tier,
    p.status

ORDER BY closed_won_revenue DESC;


/* =========================================================
   2. PARTNER WIN RATE
   ========================================================= */

SELECT
    p.partner_id,
    p.partner_name,

    COUNT(
        CASE
            WHEN d.deal_stage IN ('Closed Won', 'Closed Lost')
            THEN d.deal_id
        END
    ) AS completed_deals,

    COUNT(
        CASE
            WHEN d.deal_stage = 'Closed Won'
            THEN d.deal_id
        END
    ) AS won_deals,

    ROUND(
        100.0 *
        COUNT(
            CASE
                WHEN d.deal_stage = 'Closed Won'
                THEN d.deal_id
            END
        )
        /
        NULLIF(
            COUNT(
                CASE
                    WHEN d.deal_stage IN ('Closed Won', 'Closed Lost')
                    THEN d.deal_id
                END
            ),
            0
        ),
        2
    ) AS win_rate_percent

FROM partners p

LEFT JOIN deals d
    ON p.partner_id = d.partner_id

GROUP BY
    p.partner_id,
    p.partner_name

ORDER BY win_rate_percent DESC;


/* =========================================================
   3. PARTNER ACTIVITY
   ========================================================= */

SELECT
    p.partner_id,
    p.partner_name,
    p.status,

    COUNT(a.activity_id) AS total_activities,

    COUNT(
        CASE
            WHEN a.activity_type = 'Training'
            THEN a.activity_id
        END
    ) AS training_activities,

    COUNT(
        CASE
            WHEN a.activity_type = 'Deal Registration'
            THEN a.activity_id
        END
    ) AS deal_registration_activities,

    COUNT(
        CASE
            WHEN a.activity_type = 'Partner Meeting'
            THEN a.activity_id
        END
    ) AS partner_meetings,

    MAX(a.activity_date) AS last_activity_date

FROM partners p

LEFT JOIN activities a
    ON p.partner_id = a.partner_id

GROUP BY
    p.partner_id,
    p.partner_name,
    p.status

ORDER BY total_activities DESC;


/* =========================================================
   4. PERFORMANCE BY PARTNER TYPE
   ========================================================= */

SELECT
    p.partner_type,

    COUNT(DISTINCT p.partner_id) AS partner_count,

    COUNT(d.deal_id) AS total_deals,

    SUM(
        CASE
            WHEN d.deal_stage IN ('Proposal', 'Negotiation')
            THEN d.deal_value
            ELSE 0
        END
    ) AS pipeline_value,

    SUM(
        CASE
            WHEN d.deal_stage = 'Closed Won'
            THEN d.deal_value
            ELSE 0
        END
    ) AS closed_won_revenue

FROM partners p

LEFT JOIN deals d
    ON p.partner_id = d.partner_id

GROUP BY p.partner_type

ORDER BY closed_won_revenue DESC;


/* =========================================================
   5. PARTNER ATTRIBUTION
   ========================================================= */

SELECT
    p.partner_id,
    p.partner_name,

    SUM(
        CASE
            WHEN d.source = 'Partner Sourced'
            AND d.deal_stage = 'Closed Won'
            THEN d.deal_value
            ELSE 0
        END
    ) AS partner_sourced_revenue,

    SUM(
        CASE
            WHEN d.source = 'Partner Influenced'
            AND d.deal_stage = 'Closed Won'
            THEN d.deal_value
            ELSE 0
        END
    ) AS partner_influenced_revenue,

    SUM(
        CASE
            WHEN d.deal_stage = 'Closed Won'
            THEN d.deal_value
            ELSE 0
        END
    ) AS total_partner_revenue

FROM partners p

LEFT JOIN deals d
    ON p.partner_id = d.partner_id

GROUP BY
    p.partner_id,
    p.partner_name

ORDER BY total_partner_revenue DESC;
