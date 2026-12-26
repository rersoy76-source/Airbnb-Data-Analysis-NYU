CREATE TEMP TABLE observations AS
SELECT *, CAST(NOT available AS INT64) AS unavailable_flag,
       IF(EXTRACT(DAYOFWEEK FROM date) IN (6,7), 'Weekend', 'Weekday') AS day_type,
       CASE WHEN review_scores_value IS NULL THEN 'No Rating'
            WHEN review_scores_value >= 4.8 THEN 'Excellent'
            WHEN review_scores_value >= 4.5 THEN 'Very Good'
            WHEN review_scores_value >= 4 THEN 'Good'
            ELSE 'Below 4' END AS review_segment
FROM `confident-coder-476807-t1.airbnb_206_nyu.airbnb_master`;

SELECT MIN(date) AS first_day, MAX(date) AS last_day, COUNT(*) AS records,
       COUNT(DISTINCT listing_id) AS listings, AVG(price) AS mean_price,
       AVG(review_scores_value) AS value_score, AVG(unavailable_flag) AS unavailable_share
FROM observations;

SELECT available, COUNT(*) AS records, MIN(price) AS minimum, MAX(price) AS maximum,
       AVG(price) AS mean_price, AVG(review_scores_value) AS value_score
FROM observations GROUP BY available;

SELECT segment.dimension_name, segment.category, COUNT(DISTINCT listing_id) AS listings,
       AVG(price) AS mean_price, AVG(review_scores_value) AS value_score,
       ROUND(100 * AVG(unavailable_flag), 2) AS unavailable_pct
FROM observations
CROSS JOIN UNNEST([
  STRUCT('Response time' AS dimension_name, host_response_time AS category),
  STRUCT('Value rating', review_segment), STRUCT('Room type', room_type),
  STRUCT('Day type', day_type)
]) AS segment
GROUP BY 1, 2 ORDER BY 1, unavailable_pct DESC;

WITH daily AS (
  SELECT date, COUNT(*) AS listings, AVG(price) AS mean_price,
         AVG(unavailable_flag) AS unavailable_share
  FROM observations GROUP BY date
)
SELECT *, AVG(mean_price) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS moving_avg_7d
FROM daily ORDER BY date;

WITH monthly AS (
  SELECT DATE_TRUNC(date, MONTH) AS month_start, AVG(price) AS mean_price
  FROM observations GROUP BY 1
), comparison AS (
  SELECT *, LAG(mean_price) OVER (ORDER BY month_start) AS previous_price FROM monthly
)
SELECT *, mean_price - previous_price AS change_amount,
       100 * SAFE_DIVIDE(mean_price - previous_price, previous_price) AS change_pct
FROM comparison ORDER BY month_start;

WITH per_listing AS (
  SELECT listing_id, AVG(price) AS mean_price, COUNT(*) AS observed_days,
         SUM(unavailable_flag) AS unavailable_days, AVG(unavailable_flag) AS unavailable_share
  FROM observations GROUP BY listing_id
)
SELECT *, DENSE_RANK() OVER (ORDER BY unavailable_share DESC) AS unavailability_rank
FROM per_listing ORDER BY unavailability_rank, listing_id;
