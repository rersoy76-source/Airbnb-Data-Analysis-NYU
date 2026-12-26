SELECT COUNT(*) AS rows_total, COUNT(DISTINCT id) AS listings, COUNTIF(id IS NULL) AS missing_ids
FROM `confident-coder-476807-t1.airbnb_206_nyu.listing`;

SELECT listing_id, date, COUNT(*) AS records
FROM `confident-coder-476807-t1.airbnb_206_nyu.calendar`
GROUP BY listing_id, date
HAVING COUNT(*) > 1 OR listing_id IS NULL OR date IS NULL;

SELECT COUNT(*) AS joined_rows, COUNT(DISTINCT c.listing_id) AS listings,
       COUNTIF(l.id IS NULL) AS unmatched, COUNT(DISTINCT c.date) AS days
FROM `confident-coder-476807-t1.airbnb_206_nyu.calendar` c
LEFT JOIN `confident-coder-476807-t1.airbnb_206_nyu.listing` l ON c.listing_id = l.id;
