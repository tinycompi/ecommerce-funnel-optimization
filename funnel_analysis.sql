-- ==============================================================================
-- WARBY PARKER: MARKETING FUNNEL & A/B TEST ANALYSIS
-- ==============================================================================

-- TASK 1: Examine the survey table
SELECT *
FROM survey
LIMIT 10;


-- TASK 2: Quiz Funnel (Number of responses per question)
SELECT 
    question,
    COUNT(DISTINCT user_id) AS 'response_count'
FROM survey
GROUP BY 1;


-- TASK 4: Examine the three funnel tables
SELECT * FROM quiz LIMIT 5;
SELECT * FROM home_try_on LIMIT 5;
SELECT * FROM purchase LIMIT 5;


-- TASK 5: Combine tables with a LEFT JOIN to map the funnel
SELECT DISTINCT 
    q.user_id,
    h.user_id IS NOT NULL AS 'is_home_try_on',
    h.number_of_pairs,
    p.user_id IS NOT NULL AS 'is_purchase'
FROM quiz q
LEFT JOIN home_try_on h
    ON q.user_id = h.user_id
LEFT JOIN purchase p
    ON p.user_id = q.user_id
LIMIT 10;


-- ==============================================================================
-- BONUS INSIGHT: A/B TEST PURCHASE RATES (3-Pair vs. 5-Pair)
-- ==============================================================================

-- Calculates the conversion rate difference between the 3-pair and 5-pair groups
WITH funnel AS (
    SELECT DISTINCT 
        q.user_id,
        h.user_id IS NOT NULL AS 'is_home_try_on',
        h.number_of_pairs,
        p.user_id IS NOT NULL AS 'is_purchase'
    FROM quiz q
    LEFT JOIN home_try_on h
        ON q.user_id = h.user_id
    LEFT JOIN purchase p
        ON p.user_id = q.user_id
)
SELECT 
    number_of_pairs,
    COUNT(user_id) AS 'total_users',
    SUM(is_purchase) AS 'total_purchases',
    ROUND(1.0 * SUM(is_purchase) / COUNT(user_id), 2) AS 'conversion_rate'
FROM funnel
WHERE number_of_pairs IS NOT NULL
GROUP BY number_of_pairs;
