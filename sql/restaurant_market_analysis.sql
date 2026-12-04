
-- =====================================================
-- ZOMATO RESTAURANT MARKET INTELLIGENCE
-- Database: SQLite
-- =====================================================
-- Prerequisite:
-- Run the Python notebook to create restaurant_market.db
-- and populate the three database tables.

-- 1. Market Overview

SELECT
    COUNT(*) AS total_restaurants,
    ROUND(AVG(rating), 2) AS average_rating,
    COUNT(DISTINCT location) AS total_locations,
    SUM(votes) AS total_votes
FROM restaurants;


-- 2. Online Ordering Analysis

SELECT
    online_order,
    COUNT(*) AS restaurant_count,
    COUNT(rating) AS rated_restaurants,
    ROUND(AVG(rating), 2) AS average_rating,
    ROUND(AVG(votes), 2) AS average_votes,
    ROUND(AVG(cost_for_two), 2) AS average_cost
FROM restaurants
GROUP BY online_order;


-- 3. Top 10 Locations by Restaurant Count

SELECT
    location,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rating), 2) AS average_rating
FROM restaurants
GROUP BY location
ORDER BY restaurant_count DESC
LIMIT 10;


-- 4. Cuisine Market Analysis

SELECT
    cuisine,
    COUNT(*) AS restaurant_count,
    COUNT(rating) AS rated_restaurants,
    ROUND(AVG(rating), 2) AS average_rating,
    ROUND(AVG(cost_for_two), 2) AS average_cost
FROM restaurant_cuisines
GROUP BY cuisine
ORDER BY restaurant_count DESC;


-- 5. Price Segmentation Using CASE WHEN

SELECT
    CASE
        WHEN cost_for_two IS NULL THEN 'Unknown'
        WHEN cost_for_two < 300 THEN 'Budget'
        WHEN cost_for_two < 600 THEN 'Affordable'
        WHEN cost_for_two < 1000 THEN 'Mid-range'
        ELSE 'Premium'
    END AS price_category,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(rating), 2) AS average_rating,
    ROUND(AVG(votes), 2) AS average_votes
FROM restaurants
GROUP BY price_category
ORDER BY restaurant_count DESC;


-- 6. Location Performance Using CTEs

WITH location_summary AS (
    SELECT
        location,
        COUNT(*) AS restaurant_count,
        COUNT(rating) AS rated_restaurants,
        AVG(rating) AS average_rating
    FROM restaurants
    GROUP BY location
    HAVING COUNT(rating) >= 20
)
SELECT
    location,
    restaurant_count,
    rated_restaurants,
    ROUND(average_rating, 2) AS average_rating
FROM location_summary
ORDER BY average_rating DESC;


-- 7. Top 3 Restaurants per Location
-- Window Functions

WITH ranked_restaurants AS (
    SELECT
        name,
        location,
        rating,
        votes,
        ROW_NUMBER() OVER (
            PARTITION BY location
            ORDER BY rating DESC, votes DESC, name, address
        ) AS restaurant_rank
    FROM restaurants
    WHERE rating IS NOT NULL
      AND votes >= 100
)
SELECT *
FROM ranked_restaurants
WHERE restaurant_rank <= 3
ORDER BY location, restaurant_rank;


-- 8. Restaurant and Cuisine Analysis Using JOIN

SELECT
    r.name,
    r.location,
    c.cuisine,
    r.rating,
    r.votes
FROM restaurants AS r
INNER JOIN restaurant_cuisines AS c
    ON r.name = c.name
    AND r.address = c.address
WHERE r.rating >= 4.5
  AND r.votes >= 100
ORDER BY r.rating DESC, r.votes DESC;


-- 9. Location Market Share
-- Share of recorded restaurant supply, not sales

SELECT
    location,
    COUNT(*) AS restaurant_count,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (), 2
    ) AS market_share_percentage
FROM restaurants
GROUP BY location
ORDER BY restaurant_count DESC;


-- 10. Median Cost for Two

WITH ranked_costs AS (
    SELECT
        cost_for_two,
        ROW_NUMBER() OVER (
            ORDER BY cost_for_two
        ) AS row_num,
        COUNT(*) OVER () AS total_rows
    FROM restaurants
    WHERE cost_for_two IS NOT NULL
)
SELECT
    AVG(cost_for_two) AS median_cost_for_two
FROM ranked_costs
WHERE row_num IN (
    (total_rows + 1) / 2,
    (total_rows + 2) / 2
);


-- 11. Market Opportunity Ranking
-- Assumed weights:
-- Rating: 40%, Engagement: 30%, Competition: 30%

WITH location_summary AS (
    SELECT
        location,
        COUNT(*) AS restaurant_count,
        AVG(rating) AS average_rating,
        AVG(votes) AS average_votes
    FROM restaurants
    GROUP BY location
    HAVING COUNT(rating) >= 20
       AND COUNT(votes) > 0
),
normalized AS (
    SELECT *,
        COALESCE(
            (average_rating - MIN(average_rating) OVER ()) /
            NULLIF(MAX(average_rating) OVER () -
                   MIN(average_rating) OVER (), 0), 0.5
        ) AS rating_score,

        COALESCE(
            (average_votes - MIN(average_votes) OVER ()) /
            NULLIF(MAX(average_votes) OVER () -
                   MIN(average_votes) OVER (), 0), 0.5
        ) AS engagement_score,

        COALESCE(
            1.0 * (MAX(restaurant_count) OVER () - restaurant_count) /
            NULLIF(MAX(restaurant_count) OVER () -
                   MIN(restaurant_count) OVER (), 0), 0.5
        ) AS competition_score
    FROM location_summary
),
scored AS (
    SELECT *,
        100 * (
            0.4 * rating_score +
            0.3 * engagement_score +
            0.3 * competition_score
        ) AS opportunity_score
    FROM normalized
)
SELECT
    location,
    restaurant_count,
    ROUND(average_rating, 2) AS average_rating,
    ROUND(average_votes, 2) AS average_votes,
    ROUND(opportunity_score, 2) AS opportunity_score,
    DENSE_RANK() OVER (
        ORDER BY opportunity_score DESC
    ) AS opportunity_rank
FROM scored
ORDER BY opportunity_rank;


-- 12. Data Quality: Duplicate Restaurant Check

SELECT
    name,
    address,
    COUNT(*) AS duplicate_count
FROM restaurants
GROUP BY name, address
HAVING COUNT(*) > 1;


-- 13. Database Table Count Validation

SELECT 'restaurants' AS table_name,
       COUNT(*) AS row_count
FROM restaurants

UNION ALL

SELECT 'restaurant_listings',
       COUNT(*)
FROM restaurant_listings

UNION ALL

SELECT 'restaurant_cuisines',
       COUNT(*)
FROM restaurant_cuisines;

-- =====================================================
-- END OF SQL ANALYSIS
-- =====================================================
