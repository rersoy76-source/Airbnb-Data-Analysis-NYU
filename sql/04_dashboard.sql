SELECT *, CAST(NOT available AS INT64) AS unavailable_flag,
       IF(EXTRACT(DAYOFWEEK FROM date) IN (6,7), 'Weekend', 'Weekday') AS day_type,
       CASE WHEN review_scores_value IS NULL THEN 'No Rating'
            WHEN review_scores_value >= 4.8 THEN 'Excellent'
            WHEN review_scores_value >= 4.5 THEN 'Very Good'
            WHEN review_scores_value >= 4 THEN 'Good'
            ELSE 'Below 4' END AS review_segment
FROM `confident-coder-476807-t1.airbnb_206_nyu.airbnb_master`;
