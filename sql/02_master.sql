CREATE TABLE `confident-coder-476807-t1.airbnb_206_nyu.airbnb_master` AS
SELECT c.listing_id, c.date, c.available, c.price,
       l.room_type, l.host_response_time, l.review_scores_value
FROM `confident-coder-476807-t1.airbnb_206_nyu.calendar` c
LEFT JOIN `confident-coder-476807-t1.airbnb_206_nyu.listing` l ON c.listing_id = l.id;
