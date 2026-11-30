
-- =====================================================
-- Marketplace Intelligence Platform
-- Analysis: Seller Acquisition Intelligence
-- Query 01: Overall Lead-to-Deal Conversion
-- =====================================================

SELECT
    COUNT(DISTINCT m.mql_id) AS total_mqls,

    COUNT(DISTINCT cd.mql_id) AS closed_deals,

    COUNT(DISTINCT m.mql_id)
        - COUNT(DISTINCT cd.mql_id)
        AS mqls_without_closed_deal,

    ROUND(
        100.0 * COUNT(DISTINCT cd.mql_id)
        / NULLIF(COUNT(DISTINCT m.mql_id), 0),
        2
    ) AS conversion_rate_pct

FROM marketing_qualified_leads AS m

LEFT JOIN closed_deals AS cd
    ON m.mql_id = cd.mql_id;



-- =====================================================
-- Query 02: Lead Origin Analysis
-- =====================================================

SELECT
    COALESCE(
        NULLIF(TRIM(m.origin), ''),
        'Missing origin'
    ) AS lead_origin,

    COUNT(DISTINCT m.mql_id) AS total_mqls,

    COUNT(DISTINCT cd.mql_id) AS closed_deals,

    COUNT(DISTINCT m.mql_id)
        - COUNT(DISTINCT cd.mql_id)
        AS mqls_without_closed_deal,

    ROUND(
        100.0 * COUNT(DISTINCT cd.mql_id)
        / NULLIF(COUNT(DISTINCT m.mql_id), 0),
        2
    ) AS conversion_rate_pct

FROM marketing_qualified_leads AS m

LEFT JOIN closed_deals AS cd
    ON m.mql_id = cd.mql_id

GROUP BY
    COALESCE(
        NULLIF(TRIM(m.origin), ''),
        'Missing origin'
    )

ORDER BY
    closed_deals DESC,
    total_mqls DESC;




-- =====================================================
-- Query 03: Monthly Lead Acquisition Cohort Analysis
-- =====================================================

SELECT
    DATE_TRUNC(
        'month',
        m.first_contact_date
    )::date AS lead_month,

    COUNT(DISTINCT m.mql_id) AS total_mqls,

    COUNT(DISTINCT cd.mql_id) AS closed_deals,

    ROUND(
        100.0 * COUNT(DISTINCT cd.mql_id)
        / NULLIF(COUNT(DISTINCT m.mql_id), 0),
        2
    ) AS conversion_rate_pct

FROM marketing_qualified_leads AS m

LEFT JOIN closed_deals AS cd
    ON m.mql_id = cd.mql_id

GROUP BY
    DATE_TRUNC('month', m.first_contact_date)

ORDER BY
    lead_month;





-- =====================================================
-- Query 04: Time to Close Analysis
-- =====================================================

WITH deal_durations AS (

    SELECT
        m.mql_id,
        m.first_contact_date,
        cd.won_date,

        (
            cd.won_date::date
            - m.first_contact_date::date
        ) AS days_to_close

    FROM marketing_qualified_leads AS m

    INNER JOIN closed_deals AS cd
        ON m.mql_id = cd.mql_id
)

SELECT
    COUNT(*) AS total_closed_deals,

    COUNT(*) FILTER (
        WHERE days_to_close < 0
    ) AS negative_duration_deals,

    COUNT(*) FILTER (
        WHERE days_to_close >= 0
    ) AS valid_duration_deals,

    ROUND(
        AVG(days_to_close) FILTER (
            WHERE days_to_close >= 0
        ),
        2
    ) AS average_days_to_close,

    ROUND(
        (
            PERCENTILE_CONT(0.5)
            WITHIN GROUP (
                ORDER BY days_to_close
            ) FILTER (
                WHERE days_to_close >= 0
            )
        )::numeric,
        2
    ) AS median_days_to_close,

    MIN(days_to_close) FILTER (
        WHERE days_to_close >= 0
    ) AS minimum_days_to_close,

    MAX(days_to_close) FILTER (
        WHERE days_to_close >= 0
    ) AS maximum_days_to_close

FROM deal_durations;




-- =====================================================
-- Query 05: Investigate Negative Deal Duration
-- =====================================================

SELECT
    m.mql_id,
    m.origin,
    m.first_contact_date,
    cd.won_date,

    cd.won_date::date
        - m.first_contact_date::date
        AS days_to_close

FROM marketing_qualified_leads AS m

INNER JOIN closed_deals AS cd
    ON m.mql_id = cd.mql_id

WHERE cd.won_date::date
    < m.first_contact_date::date;




-- =====================================================
-- Query 06: Deal Closing Time Distribution
-- =====================================================

WITH deal_durations AS (

    SELECT
        m.mql_id,

        cd.won_date::date
            - m.first_contact_date::date
            AS days_to_close

    FROM marketing_qualified_leads AS m

    INNER JOIN closed_deals AS cd
        ON m.mql_id = cd.mql_id
),

valid_deals AS (

    SELECT
        mql_id,
        days_to_close,

        CASE
            WHEN days_to_close BETWEEN 0 AND 7
                THEN '01. 0-7 days'

            WHEN days_to_close BETWEEN 8 AND 30
                THEN '02. 8-30 days'

            WHEN days_to_close BETWEEN 31 AND 90
                THEN '03. 31-90 days'

            WHEN days_to_close > 90
                THEN '04. More than 90 days'
        END AS closing_duration_segment

    FROM deal_durations

    WHERE days_to_close >= 0
)

SELECT
    closing_duration_segment,

    COUNT(*) AS closed_deals,

    ROUND(
        100.0 * COUNT(*)
        / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_valid_deals

FROM valid_deals

GROUP BY closing_duration_segment

ORDER BY closing_duration_segment;



-- =====================================================
-- Query 07: Closed Deals by Business Segment
-- =====================================================

SELECT
    COALESCE(
        NULLIF(TRIM(business_segment), ''),
        'Missing segment'
    ) AS business_segment,

    COUNT(*) AS closed_deals,

    ROUND(
        100.0 * COUNT(*)
        / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_closed_deals

FROM closed_deals

GROUP BY
    COALESCE(
        NULLIF(TRIM(business_segment), ''),
        'Missing segment'
    )

ORDER BY
    closed_deals DESC;



-- =====================================================
-- Query 08: Lead-to-Deal Conversion by Business Segment
-- =====================================================

SELECT
    COALESCE(
        NULLIF(TRIM(cd.business_segment), ''),
        'Missing segment'
    ) AS business_segment,

    COUNT(DISTINCT m.mql_id) AS total_mqls,

    COUNT(DISTINCT cd.mql_id) AS closed_deals,

    ROUND(
        100.0 * COUNT(DISTINCT cd.mql_id)
        / NULLIF(COUNT(DISTINCT m.mql_id), 0),
        2
    ) AS conversion_rate_pct

FROM marketing_qualified_leads AS m

LEFT JOIN closed_deals AS cd
    ON m.mql_id = cd.mql_id

GROUP BY
    COALESCE(
        NULLIF(TRIM(cd.business_segment), ''),
        'Missing segment'
    )

ORDER BY
    conversion_rate_pct DESC NULLS LAST,
    total_mqls DESC;


-- =====================================================
-- Query 09: MQL-to-Closed-Deal Relationship Validation
-- =====================================================

SELECT
    COUNT(*) AS total_closed_deal_rows,

    COUNT(DISTINCT mql_id) AS unique_closed_deal_mqls,

    COUNT(DISTINCT seller_id) AS unique_seller_ids,

    COUNT(DISTINCT business_segment)
        AS distinct_business_segments,

    COUNT(*) FILTER (
        WHERE business_segment IS NULL
           OR TRIM(business_segment) = ''
    ) AS missing_business_segments,

    COUNT(*) FILTER (
        WHERE seller_id IS NULL
           OR TRIM(seller_id) = ''
    ) AS missing_seller_ids

FROM closed_deals;

-- =====================================================
-- Query 10: Closed Deals Seller Matching Analysis
-- =====================================================

SELECT
    COUNT(*) AS total_closed_deals,

    COUNT(s.seller_id) AS matched_sellers,

    COUNT(*) - COUNT(s.seller_id) AS unmatched_sellers,

    ROUND(
        100.0 * COUNT(s.seller_id)
        / NULLIF(COUNT(*), 0),
        2
    ) AS matched_percentage,

    ROUND(
        100.0 * (COUNT(*) - COUNT(s.seller_id))
        / NULLIF(COUNT(*), 0),
        2
    ) AS unmatched_percentage

FROM closed_deals AS cd

LEFT JOIN sellers AS s
    ON cd.seller_id = s.seller_id;



-- =====================================================
-- Query 11: Seller Matching by Business Segment
-- =====================================================

SELECT
    COALESCE(
        NULLIF(TRIM(cd.business_segment), ''),
        'Missing segment'
    ) AS business_segment,

    COUNT(*) AS total_closed_deals,

    COUNT(s.seller_id) AS matched_sellers,

    COUNT(*) - COUNT(s.seller_id) AS unmatched_sellers,

    ROUND(
        100.0 * COUNT(s.seller_id)
        / NULLIF(COUNT(*), 0),
        2
    ) AS matched_percentage

FROM closed_deals AS cd

LEFT JOIN sellers AS s
    ON cd.seller_id = s.seller_id

GROUP BY
    COALESCE(
        NULLIF(TRIM(cd.business_segment), ''),
        'Missing segment'
    )

ORDER BY
    matched_percentage DESC,
    total_closed_deals DESC;



-- =====================================================
-- Query 12: Seller Matching by Lead Origin
-- =====================================================

SELECT
    COALESCE(
        NULLIF(TRIM(m.origin), ''),
        'Missing origin'
    ) AS lead_origin,

    COUNT(*) AS total_closed_deals,

    COUNT(s.seller_id) AS matched_sellers,

    COUNT(*) - COUNT(s.seller_id) AS unmatched_sellers,

    ROUND(
        100.0 * COUNT(s.seller_id)
        / NULLIF(COUNT(*), 0),
        2
    ) AS matched_percentage

FROM marketing_qualified_leads AS m

INNER JOIN closed_deals AS cd
    ON m.mql_id = cd.mql_id

LEFT JOIN sellers AS s
    ON cd.seller_id = s.seller_id

GROUP BY
    COALESCE(
        NULLIF(TRIM(m.origin), ''),
        'Missing origin'
    )

ORDER BY
    matched_percentage DESC,
    total_closed_deals DESC;




-- =====================================================
-- Query 13: Closed Deals by Lead Origin and Business Segment
-- =====================================================

SELECT
    COALESCE(
        NULLIF(TRIM(m.origin), ''),
        'Missing origin'
    ) AS lead_origin,

    COALESCE(
        NULLIF(TRIM(cd.business_segment), ''),
        'Missing segment'
    ) AS business_segment,

    COUNT(*) AS closed_deals,

    COUNT(s.seller_id) AS matched_sellers,

    COUNT(*) - COUNT(s.seller_id) AS unmatched_sellers

FROM marketing_qualified_leads AS m

INNER JOIN closed_deals AS cd
    ON m.mql_id = cd.mql_id

LEFT JOIN sellers AS s
    ON cd.seller_id = s.seller_id

GROUP BY
    COALESCE(
        NULLIF(TRIM(m.origin), ''),
        'Missing origin'
    ),

    COALESCE(
        NULLIF(TRIM(cd.business_segment), ''),
        'Missing segment'
    )

ORDER BY
    closed_deals DESC,
    lead_origin,
    business_segment;




-- =====================================================
-- Query 14: Time to Close by Lead Origin
-- =====================================================

WITH deal_durations AS (
    SELECT
        COALESCE(
            NULLIF(TRIM(m.origin), ''),
            'Missing origin'
        ) AS lead_origin,

        cd.mql_id,

        (
            cd.won_date::date - m.first_contact_date::date
        ) AS days_to_close

    FROM marketing_qualified_leads AS m

    INNER JOIN closed_deals AS cd
        ON m.mql_id = cd.mql_id
),

valid_deal_durations AS (
    SELECT *
    FROM deal_durations
    WHERE days_to_close >= 0
)

SELECT
    lead_origin,

    COUNT(*) AS valid_closed_deals,

    ROUND(AVG(days_to_close), 2) AS average_days_to_close,

    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY days_to_close)
        AS median_days_to_close,

    MIN(days_to_close) AS minimum_days_to_close,

    MAX(days_to_close) AS maximum_days_to_close

FROM valid_deal_durations

GROUP BY lead_origin

ORDER BY average_days_to_close ASC;




-- =====================================================
-- Query 15: Closing Speed by Lead Origin
-- =====================================================

WITH deal_durations AS (
    SELECT
        COALESCE(
            NULLIF(TRIM(m.origin), ''),
            'Missing origin'
        ) AS lead_origin,

        (
            cd.won_date::date - m.first_contact_date::date
        ) AS days_to_close

    FROM marketing_qualified_leads AS m

    INNER JOIN closed_deals AS cd
        ON m.mql_id = cd.mql_id
),

valid_deals AS (
    SELECT *
    FROM deal_durations
    WHERE days_to_close >= 0
)

SELECT
    lead_origin,

    COUNT(*) AS valid_closed_deals,

    COUNT(*) FILTER (
        WHERE days_to_close <= 7
    ) AS deals_closed_within_7_days,

    COUNT(*) FILTER (
        WHERE days_to_close <= 30
    ) AS deals_closed_within_30_days,

    COUNT(*) FILTER (
        WHERE days_to_close > 30
    ) AS deals_closed_after_30_days,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE days_to_close <= 30
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS closed_within_30_days_pct

FROM valid_deals

GROUP BY lead_origin

ORDER BY
    closed_within_30_days_pct DESC,
    valid_closed_deals DESC;


-- =====================================================
-- Query 16: Declared Monthly Revenue by Business Segment
-- =====================================================

SELECT
    COALESCE(
        NULLIF(TRIM(business_segment), ''),
        'Missing segment'
    ) AS business_segment,

    COUNT(*) AS total_closed_deals,

    COUNT(*) FILTER (
        WHERE declared_monthly_revenue > 0
    ) AS deals_with_positive_declared_revenue,

    COUNT(*) FILTER (
        WHERE declared_monthly_revenue = 0
    ) AS deals_with_zero_declared_revenue,

    ROUND(
        AVG(NULLIF(declared_monthly_revenue, 0)),
        2
    ) AS average_positive_declared_monthly_revenue,

    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (
            ORDER BY NULLIF(declared_monthly_revenue, 0)
        )::numeric,
        2
    ) AS median_positive_declared_monthly_revenue,

    MAX(declared_monthly_revenue) AS maximum_declared_monthly_revenue

FROM closed_deals

GROUP BY
    COALESCE(
        NULLIF(TRIM(business_segment), ''),
        'Missing segment'
    )

ORDER BY
    average_positive_declared_monthly_revenue DESC NULLS LAST;



-- =====================================================
-- Query 17: Highest Declared Monthly Revenue Deals
-- =====================================================

SELECT
    mql_id,
    seller_id,
    business_segment,
    won_date,
    declared_monthly_revenue

FROM closed_deals

WHERE declared_monthly_revenue > 0

ORDER BY declared_monthly_revenue DESC

LIMIT 15;



-- =====================================================
-- Query 18: Investigate Highest Revenue Deal
-- =====================================================

SELECT *
FROM closed_deals
WHERE mql_id = '6a10f542e6f79265c34a405dbc928e37';


-- =====================================================
-- Query 19: Declared Monthly Revenue Distribution
-- =====================================================

SELECT
    CASE
        WHEN declared_monthly_revenue = 0
            THEN 'Zero'

        WHEN declared_monthly_revenue < 10000
            THEN '1 - 9,999'

        WHEN declared_monthly_revenue < 100000
            THEN '10,000 - 99,999'

        WHEN declared_monthly_revenue < 1000000
            THEN '100,000 - 999,999'

        WHEN declared_monthly_revenue < 10000000
            THEN '1,000,000 - 9,999,999'

        ELSE '10,000,000+'
    END AS revenue_band,

    COUNT(*) AS deal_count,

    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM closed_deals),
        2
    ) AS percentage_of_all_deals

FROM closed_deals

GROUP BY 1

ORDER BY
    MIN(
        CASE
            WHEN declared_monthly_revenue = 0 THEN 1
            WHEN declared_monthly_revenue < 10000 THEN 2
            WHEN declared_monthly_revenue < 100000 THEN 3
            WHEN declared_monthly_revenue < 1000000 THEN 4
            WHEN declared_monthly_revenue < 10000000 THEN 5
            ELSE 6
        END
    );


 