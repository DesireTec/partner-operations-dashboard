-- Partner Operations Dashboard
-- Partner Health Score
-- Combines commercial performance and partner engagement

WITH partner_metrics AS (

    SELECT
        p.partner_id,
        p.partner_name,
        p.partner_type,
        p.region,
        p.tier,
        p.status,

        COALESCE(SUM(
            CASE
                WHEN d.deal_stage = 'Closed Won'
                THEN d.deal_value
                ELSE 0
            END
        ), 0) AS revenue,

        COALESCE(SUM(
            CASE
                WHEN d.deal_stage IN ('Proposal', 'Negotiation')
                THEN d.deal_value
                ELSE 0
            END
        ), 0) AS pipeline,

        COUNT(DISTINCT d.deal_id) AS deal_count,

        COUNT(DISTINCT a.activity_id) AS activity_count,

        MAX(a.activity_date) AS last_activity_date

    FROM partners p

    LEFT JOIN deals d
        ON p.partner_id = d.partner_id

    LEFT JOIN activities a
        ON p.partner_id = a.partner_id

    GROUP BY
        p.partner_id,
        p.partner_name,
        p.partner_type,
        p.region,
        p.tier,
        p.status
)

SELECT
    partner_id,
    partner_name,
    partner_type,
    region,
    tier,
    status,
    revenue,
    pipeline,
    deal_count,
    activity_count,
    last_activity_date,

    (
        CASE
            WHEN revenue >= 150000 THEN 30
            WHEN revenue >= 75000 THEN 20
            WHEN revenue > 0 THEN 10
            ELSE 0
        END

        +

        CASE
            WHEN pipeline >= 150000 THEN 25
            WHEN pipeline >= 75000 THEN 15
            WHEN pipeline > 0 THEN 10
            ELSE 0
        END

        +

        CASE
            WHEN activity_count >= 3 THEN 25
            WHEN activity_count >= 2 THEN 15
            WHEN activity_count = 1 THEN 10
            ELSE 0
        END

        +

        CASE
            WHEN status = 'Active' THEN 20
            ELSE 0
        END
    ) AS health_score

FROM partner_metrics

ORDER BY health_score DESC;
