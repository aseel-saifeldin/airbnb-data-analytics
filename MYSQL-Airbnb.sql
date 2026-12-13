CREATE DATABASE  IF NOT EXISTS airbnb;

USE airbnb;


CREATE TABLE listings (
  listing_id INT NOT NULL,
  name VARCHAR(500) NULL,
  host_id INT NOT NULL,
  host_since VARCHAR(50) NULL,
  host_location VARCHAR(500) NULL,
  host_response_time VARCHAR(30) NULL,
  host_response_rate DECIMAL(3,2) NULL,
  host_acceptance_rate DECIMAL(3,2) NULL,
  host_is_superhost CHAR(1) NULL,
  host_total_listings_count INT NULL,
  host_has_profile_pic CHAR(1) NULL,
  host_identity_verified CHAR(1) NULL,
  neighbourhood VARCHAR(100) NOT NULL,
  district VARCHAR(50) NULL,
  city VARCHAR(50) NOT NULL,
  latitude DECIMAL(12,9) NOT NULL,
  longitude DECIMAL(12,9) NOT NULL,
  property_type VARCHAR(100) NOT NULL,
  room_type VARCHAR(30) NOT NULL,
  accommodates INT NOT NULL,
  bedrooms INT NULL,
  amenities TEXT NOT NULL,
  price INT NOT NULL,
  minimum_nights INT NOT NULL,
  maximum_nights INT NOT NULL,
  review_scores_rating INT NULL,
  review_scores_accuracy INT NULL,
  review_scores_cleanliness INT NULL,
  review_scores_checkin INT NULL,
  review_scores_communication INT NULL,
  review_scores_location INT NULL,
  review_scores_value INT NULL,
  instant_bookable CHAR(1) NOT NULL,
  PRIMARY KEY (listing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


LOAD DATA LOCAL INFILE 'C:/Users/HP/Downloads/Listings 4.csv'
INTO TABLE listings
CHARACTER SET binary
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(listing_id, @name, host_id, @host_since, @host_location, @host_response_time,
 @host_response_rate, @host_acceptance_rate, @host_is_superhost, @host_total_listings_count,
 @host_has_profile_pic, @host_identity_verified, @neighbourhood, @district, city,
 latitude, longitude, property_type, room_type, accommodates, @bedrooms, amenities,
 price, minimum_nights, maximum_nights, @rs_rating, @rs_accuracy, @rs_cleanliness,
 @rs_checkin, @rs_communication, @rs_location, @rs_value, instant_bookable)
SET name                        = NULLIF(CONVERT(REPLACE(@name, X'4181', 'A') USING utf8mb4), ''),
    neighbourhood               = CONVERT(REPLACE(@neighbourhood, X'4181', 'A') USING utf8mb4),
    host_location               = NULLIF(CONVERT(REPLACE(@host_location, X'4181', 'A') USING utf8mb4), ''),
    host_since                  = NULLIF(@host_since, ''),
    host_response_time          = NULLIF(@host_response_time, ''),
    host_response_rate          = NULLIF(@host_response_rate, ''),
    host_acceptance_rate        = NULLIF(@host_acceptance_rate, ''),
    host_is_superhost           = NULLIF(@host_is_superhost, ''),
    host_total_listings_count   = NULLIF(@host_total_listings_count, ''),
    host_has_profile_pic        = NULLIF(@host_has_profile_pic, ''),
    host_identity_verified      = NULLIF(@host_identity_verified, ''),
    district                    = NULLIF(@district, ''),
    bedrooms                    = NULLIF(@bedrooms, ''),
    review_scores_rating        = NULLIF(@rs_rating, ''),
    review_scores_accuracy      = NULLIF(@rs_accuracy, ''),
    review_scores_cleanliness   = NULLIF(@rs_cleanliness, ''),
    review_scores_checkin       = NULLIF(@rs_checkin, ''),
    review_scores_communication = NULLIF(@rs_communication, ''),
    review_scores_location      = NULLIF(@rs_location, ''),
    review_scores_value         = NULLIF(@rs_value, '');
    
    
    CREATE TABLE Review (
  listing_id INT NOT NULL,
  review_id INT NOT NULL,
 `date` VARCHAR(50) NULL,
 reviewer_id INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

  
-- 1. Create a new table
CREATE TABLE Review (
    listing_id INT NOT NULL,
    review_id INT NOT NULL,
    `date` VARCHAR(50) NULL,
    reviewer_id INT NOT NULL
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';

-- 2. Import Reviews.csv
LOAD DATA LOCAL INFILE 'C:/Users/HP/Downloads/Reviews.csv'
INTO TABLE Review
CHARACTER SET binary
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(listing_id, review_id, @date, reviewer_id)
SET
    `date` = NULLIF(@date, '');

CREATE TABLE review2
    SELECT*
    FROM review;
    
    SELECT
    review_id,
    COUNT(*) AS duplicate_count
FROM Review
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

SELECT
    listing_id,
    review_id,
    COUNT(*) AS duplicate_count
FROM Review
GROUP BY listing_id, review_id
HAVING COUNT(*) > 1;

    select count(*)
    FROM review;
    CREATE TABLE listings2
    SELECT*
    FROM LISTINGS;

    SELECT*
    FROM LISTINGS2;
   
     SELECT*
    FROM LISTINGS2;
    
    
  SELECT*,
ROW_NUMBER()over(partition by `listing_id`, `name`, `host_id`, `host_since`, `host_location`, `host_response_time`, `host_response_rate`, `host_acceptance_rate`, `host_is_superhost`, `host_total_listings_count`, `host_has_profile_pic`, `host_identity_verified`, `neighbourhood`, `district`, `city`, `latitude`, `longitude`, `property_type`, `room_type`, `accommodates`, `bedrooms`, `amenities`, `price`, `minimum_nights`, `maximum_nights`, `review_scores_rating`, `review_scores_accuracy`, `review_scores_cleanliness`, `review_scores_checkin`, `review_scores_communication`, `review_scores_location`, `review_scores_value`, `instant_bookable`) as ` row_number`
from listings2;


CREATE TABLE `listings3` (
  `listing_id` int NOT NULL,
  `name` varchar(500) DEFAULT NULL,
  `host_id` int NOT NULL,
  `host_since` varchar(50) DEFAULT NULL,
  `host_location` varchar(500) DEFAULT NULL,
  `host_response_time` varchar(30) DEFAULT NULL,
  `host_response_rate` decimal(3,2) DEFAULT NULL,
  `host_acceptance_rate` decimal(3,2) DEFAULT NULL,
  `host_is_superhost` char(1) DEFAULT NULL,
  `host_total_listings_count` int DEFAULT NULL,
  `host_has_profile_pic` char(1) DEFAULT NULL,
  `host_identity_verified` char(1) DEFAULT NULL,
  `neighbourhood` varchar(100) NOT NULL,
  `district` varchar(50) DEFAULT NULL,
  `city` varchar(50) NOT NULL,
  `latitude` decimal(12,9) NOT NULL,
  `longitude` decimal(12,9) NOT NULL,
  `property_type` varchar(100) NOT NULL,
  `room_type` varchar(30) NOT NULL,
  `accommodates` int NOT NULL,
  `bedrooms` int DEFAULT NULL,
  `amenities` text NOT NULL,
  `price` int NOT NULL,
  `minimum_nights` int NOT NULL,
  `maximum_nights` int NOT NULL,
  `review_scores_rating` int DEFAULT NULL,
  `review_scores_accuracy` int DEFAULT NULL,
  `review_scores_cleanliness` int DEFAULT NULL,
  `review_scores_checkin` int DEFAULT NULL,
  `review_scores_communication` int DEFAULT NULL,
  `review_scores_location` int DEFAULT NULL,
  `review_scores_value` int DEFAULT NULL,
  `instant_bookable` char(1) NOT NULL,
  `row_number` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


insert into listings3
SELECT*,
ROW_NUMBER()over(partition by `listing_id`, `name`, `host_id`, `host_since`, `host_location`, `host_response_time`, `host_response_rate`, `host_acceptance_rate`, `host_is_superhost`, `host_total_listings_count`, `host_has_profile_pic`, `host_identity_verified`, `neighbourhood`, `district`, `city`, `latitude`, `longitude`, `property_type`, `room_type`, `accommodates`, `bedrooms`, `amenities`, `price`, `minimum_nights`, `maximum_nights`, `review_scores_rating`, `review_scores_accuracy`, `review_scores_cleanliness`, `review_scores_checkin`, `review_scores_communication`, `review_scores_location`, `review_scores_value`, `instant_bookable`) as ` row_number`
from listings2;

select*
from listings3;

DESCRIBE listings3;

SELECT 'listings' AS table_name, COUNT(*) AS total_rows
FROM listings

UNION ALL

SELECT 'listings2', COUNT(*)
FROM listings2

UNION ALL

SELECT 'listings3', COUNT(*)
FROM listings3;

SELECT COUNT(*)
FROM listings3
WHERE`row_number` > 1;

    UPDATE listings3
SET
   `name` = TRIM(`name`),
    city = TRIM(LOWER(city)),
    district = TRIM(LOWER(district)),
    neighbourhood = TRIM(LOWER(neighbourhood)),
    room_type = TRIM(LOWER(room_type)),
    property_type = TRIM(LOWER(property_type)),
    host_response_time = TRIM(LOWER(host_response_time));
    
   WITH unique_values AS (

    SELECT
        'district' AS column_name,
        district AS value,
        ROW_NUMBER() OVER (ORDER BY district) AS rn
    FROM (
        SELECT DISTINCT district
        FROM listings3
        WHERE district IS NOT NULL
    ) AS d

    UNION ALL

    SELECT
        'host_location',
        host_location,
        ROW_NUMBER() OVER (ORDER BY host_location)
    FROM (
        SELECT DISTINCT host_location
        FROM listings3
        WHERE host_location IS NOT NULL
    ) AS h

    UNION ALL

    SELECT
        'city',
        city,
        ROW_NUMBER() OVER (ORDER BY city)
    FROM (
        SELECT DISTINCT city
        FROM listings3
        WHERE city IS NOT NULL
    ) AS c

    UNION ALL

    SELECT
        'room_type',
        room_type,
        ROW_NUMBER() OVER (ORDER BY room_type)
    FROM (
        SELECT DISTINCT room_type
        FROM listings3
        WHERE room_type IS NOT NULL
    ) AS r

    UNION ALL

    SELECT
        'property_type',
        property_type,
        ROW_NUMBER() OVER (ORDER BY property_type)
    FROM (
        SELECT DISTINCT property_type
        FROM listings3
        WHERE property_type IS NOT NULL
    ) AS p

    UNION ALL

    SELECT
        'host_response_time',
        host_response_time,
        ROW_NUMBER() OVER (ORDER BY host_response_time)
    FROM (
        SELECT DISTINCT host_response_time
        FROM listings3
        WHERE host_response_time IS NOT NULL
    ) AS rt
)

SELECT
    MAX(CASE WHEN column_name = 'district' THEN value END) AS district,
    MAX(CASE WHEN column_name = 'host_location' THEN value END) AS host_location,
    MAX(CASE WHEN column_name = 'city' THEN value END) AS city,
    MAX(CASE WHEN column_name = 'room_type' THEN value END) AS room_type,
    MAX(CASE WHEN column_name = 'property_type' THEN value END) AS property_type,
    MAX(CASE WHEN column_name = 'host_response_time' THEN value END) AS host_response_time

FROM unique_values
GROUP BY rn
ORDER BY rn;

SELECT*
FROM listings3;


UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_location) AS host_location
    FROM listings3
    WHERE host_location IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_location) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_location = lis2.host_location
WHERE lis1.host_location IS NULL;



UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_since) AS host_since
    FROM listings3
    WHERE host_since IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_since) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_since = lis2.host_since
WHERE lis1.host_since IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_response_time) AS host_response_time
    FROM listings3
    WHERE host_response_time IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_response_time) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_response_time = lis2.host_response_time
WHERE lis1.host_response_time IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_response_rate) AS host_response_rate
    FROM listings3
    WHERE host_response_rate IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_response_rate) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_response_rate = lis2.host_response_rate
WHERE lis1.host_response_rate IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_is_superhost) AS host_is_superhost
    FROM listings3
    WHERE host_is_superhost IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_is_superhost) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_is_superhost = lis2.host_is_superhost
WHERE lis1.host_is_superhost IS NULL;


UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_total_listings_count) AS host_total_listings_count
    FROM listings3
    WHERE host_total_listings_count IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_total_listings_count) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_total_listings_count = lis2.host_total_listings_count
WHERE lis1.host_total_listings_count IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_has_profile_pic) AS host_has_profile_pic
    FROM listings3
    WHERE host_has_profile_pic IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_has_profile_pic) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_has_profile_pic = lis2.host_has_profile_pic
WHERE lis1.host_has_profile_pic IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_identity_verified) AS host_identity_verified
    FROM listings3
    WHERE host_identity_verified IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_identity_verified) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_identity_verified = lis2.host_identity_verified
WHERE lis1.host_identity_verified IS NULL;

DESCRIBE LISTINGS3;

SELECT
    host_since,
    COUNT(*) AS Total
FROM LISTINGS3
GROUP BY host_since
ORDER BY host_since
LIMIT 100;



SELECT host_since
FROM LISTINGS3
WHERE host_since IS NOT NULL
AND STR_TO_DATE(host_since, '%c/%e/%Y') IS NULL;

UPDATE LISTINGS3
SET host_since = DATE_FORMAT(
    STR_TO_DATE(host_since, '%c/%e/%Y'),
    '%Y-%m-%d'
)
WHERE host_since IS NOT NULL;

SELECT COUNT(*) AS Old_Format
FROM LISTINGS3
WHERE host_since LIKE '%/%';

ALTER TABLE LISTINGS3
MODIFY COLUMN host_since DATE;

DESCRIBE listings3;


;

CREATE TABLE listings (
  listing_id INT NOT NULL,
  name VARCHAR(500) NULL,
  host_id INT NOT NULL,
  host_since VARCHAR(50) NULL,
  host_location VARCHAR(500) NULL,
  host_response_time VARCHAR(30) NULL,
  host_response_rate DECIMAL(3,2) NULL,
  host_acceptance_rate DECIMAL(3,2) NULL,
  host_is_superhost CHAR(1) NULL,
  host_total_listings_count INT NULL,
  host_has_profile_pic CHAR(1) NULL,
  host_identity_verified CHAR(1) NULL,
  neighbourhood VARCHAR(100) NOT NULL,
  district VARCHAR(50) NULL,
  city VARCHAR(50) NOT NULL,
  latitude DECIMAL(12,9) NOT NULL,
  longitude DECIMAL(12,9) NOT NULL,
  property_type VARCHAR(100) NOT NULL,
  room_type VARCHAR(30) NOT NULL,
  accommodates INT NOT NULL,
  bedrooms INT NULL,
  amenities TEXT NOT NULL,
  price INT NOT NULL,
  minimum_nights INT NOT NULL,
  maximum_nights INT NOT NULL,
  review_scores_rating INT NULL,
  review_scores_accuracy INT NULL,
  review_scores_cleanliness INT NULL,
  review_scores_checkin INT NULL,
  review_scores_communication INT NULL,
  review_scores_location INT NULL,
  review_scores_value INT NULL,
  instant_bookable CHAR(1) NOT NULL,
  PRIMARY KEY (listing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


LOAD DATA LOCAL INFILE 'C:/Users/HP/Downloads/Listings 4.csv'
INTO TABLE listings
CHARACTER SET binary
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(listing_id, @name, host_id, @host_since, @host_location, @host_response_time,
 @host_response_rate, @host_acceptance_rate, @host_is_superhost, @host_total_listings_count,
 @host_has_profile_pic, @host_identity_verified, @neighbourhood, @district, city,
 latitude, longitude, property_type, room_type, accommodates, @bedrooms, amenities,
 price, minimum_nights, maximum_nights, @rs_rating, @rs_accuracy, @rs_cleanliness,
 @rs_checkin, @rs_communication, @rs_location, @rs_value, instant_bookable)
SET name                        = NULLIF(CONVERT(REPLACE(@name, X'4181', 'A') USING utf8mb4), ''),
    neighbourhood               = CONVERT(REPLACE(@neighbourhood, X'4181', 'A') USING utf8mb4),
    host_location               = NULLIF(CONVERT(REPLACE(@host_location, X'4181', 'A') USING utf8mb4), ''),
    host_since                  = NULLIF(@host_since, ''),
    host_response_time          = NULLIF(@host_response_time, ''),
    host_response_rate          = NULLIF(@host_response_rate, ''),
    host_acceptance_rate        = NULLIF(@host_acceptance_rate, ''),
    host_is_superhost           = NULLIF(@host_is_superhost, ''),
    host_total_listings_count   = NULLIF(@host_total_listings_count, ''),
    host_has_profile_pic        = NULLIF(@host_has_profile_pic, ''),
    host_identity_verified      = NULLIF(@host_identity_verified, ''),
    district                    = NULLIF(@district, ''),
    bedrooms                    = NULLIF(@bedrooms, ''),
    review_scores_rating        = NULLIF(@rs_rating, ''),
    review_scores_accuracy      = NULLIF(@rs_accuracy, ''),
    review_scores_cleanliness   = NULLIF(@rs_cleanliness, ''),
    review_scores_checkin       = NULLIF(@rs_checkin, ''),
    review_scores_communication = NULLIF(@rs_communication, ''),
    review_scores_location      = NULLIF(@rs_location, ''),
    review_scores_value         = NULLIF(@rs_value, '');
    
    
    CREATE TABLE listings2
    SELECT*
    FROM LISTINGS;

    SELECT*
    FROM LISTINGS2;
    
    
  SELECT*,
ROW_NUMBER()over(partition by `listing_id`, `name`, `host_id`, `host_since`, `host_location`, `host_response_time`, `host_response_rate`, `host_acceptance_rate`, `host_is_superhost`, `host_total_listings_count`, `host_has_profile_pic`, `host_identity_verified`, `neighbourhood`, `district`, `city`, `latitude`, `longitude`, `property_type`, `room_type`, `accommodates`, `bedrooms`, `amenities`, `price`, `minimum_nights`, `maximum_nights`, `review_scores_rating`, `review_scores_accuracy`, `review_scores_cleanliness`, `review_scores_checkin`, `review_scores_communication`, `review_scores_location`, `review_scores_value`, `instant_bookable`) as ` row_number`
from listings2;


CREATE TABLE `listings3` (
  `listing_id` int NOT NULL,
  `name` varchar(500) DEFAULT NULL,
  `host_id` int NOT NULL,
  `host_since` varchar(50) DEFAULT NULL,
  `host_location` varchar(500) DEFAULT NULL,
  `host_response_time` varchar(30) DEFAULT NULL,
  `host_response_rate` decimal(3,2) DEFAULT NULL,
  `host_acceptance_rate` decimal(3,2) DEFAULT NULL,
  `host_is_superhost` char(1) DEFAULT NULL,
  `host_total_listings_count` int DEFAULT NULL,
  `host_has_profile_pic` char(1) DEFAULT NULL,
  `host_identity_verified` char(1) DEFAULT NULL,
  `neighbourhood` varchar(100) NOT NULL,
  `district` varchar(50) DEFAULT NULL,
  `city` varchar(50) NOT NULL,
  `latitude` decimal(12,9) NOT NULL,
  `longitude` decimal(12,9) NOT NULL,
  `property_type` varchar(100) NOT NULL,
  `room_type` varchar(30) NOT NULL,
  `accommodates` int NOT NULL,
  `bedrooms` int DEFAULT NULL,
  `amenities` text NOT NULL,
  `price` int NOT NULL,
  `minimum_nights` int NOT NULL,
  `maximum_nights` int NOT NULL,
  `review_scores_rating` int DEFAULT NULL,
  `review_scores_accuracy` int DEFAULT NULL,
  `review_scores_cleanliness` int DEFAULT NULL,
  `review_scores_checkin` int DEFAULT NULL,
  `review_scores_communication` int DEFAULT NULL,
  `review_scores_location` int DEFAULT NULL,
  `review_scores_value` int DEFAULT NULL,
  `instant_bookable` char(1) NOT NULL,
  `row_number` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


insert into listings3
SELECT*,
ROW_NUMBER()over(partition by `listing_id`, `name`, `host_id`, `host_since`, `host_location`, `host_response_time`, `host_response_rate`, `host_acceptance_rate`, `host_is_superhost`, `host_total_listings_count`, `host_has_profile_pic`, `host_identity_verified`, `neighbourhood`, `district`, `city`, `latitude`, `longitude`, `property_type`, `room_type`, `accommodates`, `bedrooms`, `amenities`, `price`, `minimum_nights`, `maximum_nights`, `review_scores_rating`, `review_scores_accuracy`, `review_scores_cleanliness`, `review_scores_checkin`, `review_scores_communication`, `review_scores_location`, `review_scores_value`, `instant_bookable`) as ` row_number`
from listings2;

select*
from listings3;


SELECT 'listings' AS table_name, COUNT(*) AS total_rows
FROM listings

UNION ALL

SELECT 'listings2', COUNT(*)
FROM listings2

UNION ALL

SELECT 'listings3', COUNT(*)
FROM listings3;

SELECT COUNT(*)
FROM listings3
WHERE`row_number` > 1;


    
    UPDATE listings3
SET
   `name` = TRIM(`name`),
    city = TRIM(LOWER(city)),
    district = TRIM(LOWER(district)),
    neighbourhood = TRIM(LOWER(neighbourhood)),
    room_type = TRIM(LOWER(room_type)),
    property_type = TRIM(LOWER(property_type)),
    host_response_time = TRIM(LOWER(host_response_time));
    
   WITH unique_values AS (

    SELECT
        'district' AS column_name,
        district AS value,
        ROW_NUMBER() OVER (ORDER BY district) AS rn
    FROM (
        SELECT DISTINCT district
        FROM listings3
        WHERE district IS NOT NULL
    ) AS d

    UNION ALL

    SELECT
        'host_location',
        host_location,
        ROW_NUMBER() OVER (ORDER BY host_location)
    FROM (
        SELECT DISTINCT host_location
        FROM listings3
        WHERE host_location IS NOT NULL
    ) AS h

    UNION ALL

    SELECT
        'city',
        city,
        ROW_NUMBER() OVER (ORDER BY city)
    FROM (
        SELECT DISTINCT city
        FROM listings3
        WHERE city IS NOT NULL
    ) AS c

    UNION ALL

    SELECT
        'room_type',
        room_type,
        ROW_NUMBER() OVER (ORDER BY room_type)
    FROM (
        SELECT DISTINCT room_type
        FROM listings3
        WHERE room_type IS NOT NULL
    ) AS r

    UNION ALL

    SELECT
        'property_type',
        property_type,
        ROW_NUMBER() OVER (ORDER BY property_type)
    FROM (
        SELECT DISTINCT property_type
        FROM listings3
        WHERE property_type IS NOT NULL
    ) AS p

    UNION ALL

    SELECT
        'host_response_time',
        host_response_time,
        ROW_NUMBER() OVER (ORDER BY host_response_time)
    FROM (
        SELECT DISTINCT host_response_time
        FROM listings3
        WHERE host_response_time IS NOT NULL
    ) AS rt
     UNION ALL

    SELECT
        'neighbourhood',
         neighbourhood,
        ROW_NUMBER() OVER (ORDER BY  neighbourhood)
    FROM (
        SELECT DISTINCT neighbourhood
        FROM listings3
        WHERE  neighbourhood IS NOT NULL
    ) AS nh
)

SELECT
    MAX(CASE WHEN column_name = 'district' THEN value END) AS district,
    MAX(CASE WHEN column_name = 'host_location' THEN value END) AS host_location,
    MAX(CASE WHEN column_name = 'city' THEN value END) AS city,
    MAX(CASE WHEN column_name = 'room_type' THEN value END) AS room_type,
    MAX(CASE WHEN column_name = 'property_type' THEN value END) AS property_type,
    MAX(CASE WHEN column_name = 'host_response_time' THEN value END) AS host_response_time,
     MAX(CASE WHEN column_name ='neighbourhood' THEN value END) AS  neighbourhood
FROM unique_values
GROUP BY rn
ORDER BY rn;

SELECT*
FROM listings3;


UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_location) AS host_location
    FROM listings3
    WHERE host_location IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_location) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_location = lis2.host_location
WHERE lis1.host_location IS NULL;



UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_since) AS host_since
    FROM listings3
    WHERE host_since IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_since) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_since = lis2.host_since
WHERE lis1.host_since IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_response_time) AS host_response_time
    FROM listings3
    WHERE host_response_time IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_response_time) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_response_time = lis2.host_response_time
WHERE lis1.host_response_time IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_response_rate) AS host_response_rate
    FROM listings3
    WHERE host_response_rate IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_response_rate) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_response_rate = lis2.host_response_rate
WHERE lis1.host_response_rate IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_is_superhost) AS host_is_superhost
    FROM listings3
    WHERE host_is_superhost IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_is_superhost) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_response_rate = lis2.host_is_superhost
WHERE lis1.host_is_superhost IS NULL;


UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_total_listings_count) AS host_total_listings_count
    FROM listings3
    WHERE host_total_listings_count IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_total_listings_count) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_total_listings_count = lis2.host_total_listings_count
WHERE lis1.host_total_listings_count IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_has_profile_pic) AS host_has_profile_pic
    FROM listings3
    WHERE host_has_profile_pic IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_has_profile_pic) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_has_profile_pic = lis2.host_has_profile_pic
WHERE lis1.host_has_profile_pic IS NULL;

UPDATE listings3 AS lis1
JOIN (
    SELECT
        host_id,
        MAX(host_identity_verified) AS host_identity_verified
    FROM listings3
    WHERE host_identity_verified IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(DISTINCT host_identity_verified) = 1
) AS lis2
    ON lis1.host_id = lis2.host_id
SET lis1.host_identity_verified = lis2.host_identity_verified
WHERE lis1.host_identity_verified IS NULL;

DESCRIBE LISTINGS3;

SELECT
    host_since,
    COUNT(*) AS Total
FROM LISTINGS3
GROUP BY host_since
ORDER BY host_since
LIMIT 100;



SELECT host_since
FROM LISTINGS3
WHERE host_since IS NOT NULL
AND STR_TO_DATE(host_since, '%c/%e/%Y') IS NULL;

UPDATE LISTINGS3
SET host_since = DATE_FORMAT(
    STR_TO_DATE(host_since, '%c/%e/%Y'),
    '%Y-%m-%d'
)
WHERE host_since IS NOT NULL;

SELECT COUNT(*) AS Old_Format
FROM LISTINGS3
WHERE host_since LIKE '%/%';

ALTER TABLE LISTINGS3
MODIFY COLUMN host_since DATE;
reviews
select*
FROM listings3;


SELECT
    city,
    COUNT(listing_id) AS Total_listings_in_city,
    CONCAT(
    ROUND(
        COUNT(listing_id) * 100.0 /
        (SELECT COUNT(listing_id) FROM listings3),
        2), '%'
    ) AS City_share_percentage
FROM listings3
GROUP BY city
ORDER BY Total_listings_in_city DESC;


select*
FROM listings3;


SELECT
    city,
    district,
    COUNT(listing_id) AS total_listings_in_dis,

    CONCAT(
        ROUND(
            COUNT(listing_id) * 100.0 /
            (
                SELECT COUNT(lis2.listing_id)
                FROM listings3 AS lis2
                WHERE lis2.city = lis1.city
            ),
            2
        ), '%'
    ) AS district_share_percentage

FROM listings3 AS lis1

GROUP BY city, district

ORDER BY city, total_listings_in_dis DESC;




WITH neighbourhood_rank AS (
    SELECT
        city,
        district,
        neighbourhood,
        COUNT(listing_id) AS total_listings_in_nei,
CONCAT(
        ROUND(
            COUNT(listing_id) * 100.0 /
            SUM(COUNT(listing_id)) OVER (PARTITION BY city),
            2),'%'
        ) AS neighbourhood_share_percentage,

        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY COUNT(listing_id) DESC
        ) AS ranking

    FROM listings3
    GROUP BY city, district, neighbourhood
)

SELECT *
FROM neighbourhood_rank
WHERE ranking <= 5
ORDER BY city, ranking;


WITH neighbourhood_rank AS (
    SELECT
        city,
        district,
        neighbourhood,
        COUNT(listing_id) AS total_listings_in_nei,
CONCAT(
        ROUND(
            COUNT(listing_id) * 100.0 /
            SUM(COUNT(listing_id)) OVER (PARTITION BY city),
            2),'%'
        ) AS neighbourhood_share_percentage,

        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY COUNT(listing_id) ASC
        ) AS ranking

    FROM listings3
    GROUP BY city, district, neighbourhood
)

SELECT *
FROM neighbourhood_rank
WHERE ranking <= 5
ORDER BY city, ranking;


SELECT
    city,
    COUNT(listing_id) AS missing_district_listings
FROM listings3
WHERE district IS NULL
GROUP BY city
ORDER BY missing_district_listings DESC;


SELECT
    city,
    room_type,
    COUNT(listing_id) AS total_list,
    CONCAT(
        ROUND(
            COUNT(listing_id) * 100.0 /
            (
                SELECT COUNT(listing_id)
                FROM listings3 AS lis2
                WHERE lis1.city = lis2.city
           ),
            2
        ),
        '%'
    ) AS room_type_percentage
FROM listings3 AS lis1
GROUP BY city, room_type
ORDER BY city, total_list DESC;

WITH cte1 AS (
    SELECT
        city,
       property_type,
        COUNT(listing_id) AS total_listings_in_nei,
CONCAT(
        ROUND(
            COUNT(listing_id) * 100.0 /
            SUM(COUNT(listing_id)) OVER (PARTITION BY city),
            2),'%'
        ) AS property_type_share_percentage,

        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY COUNT(listing_id) desc
        ) AS ranking

    FROM listings3
    GROUP BY city, property_type
)

SELECT *
FROM cte1
WHERE ranking <= 3
ORDER BY city, ranking;

WITH d AS (
    SELECT
        city,
        district,
        COUNT(listing_id) AS total_district_listings,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY COUNT(listing_id) DESC
        ) AS rn
    FROM listings3
    GROUP BY city, district
),

n AS (
    SELECT
        city,
        neighbourhood,
        COUNT(listing_id) AS total_neighbourhood,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY COUNT(listing_id) DESC
        ) AS rn
    FROM listings3
    GROUP BY city, neighbourhood
),

p AS (
    SELECT
        city,
        property_type,
        COUNT(listing_id) AS total_property_type,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY COUNT(listing_id) DESC
        ) AS rn
    FROM listings3
    GROUP BY city, property_type
),

r AS (
    SELECT
        city,
        room_type,
        COUNT(listing_id) AS total_room_type,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY COUNT(listing_id) DESC
        ) AS rn
    FROM listings3
    GROUP BY city, room_type
)

SELECT
    d.city,

    d.district AS top_district,
    d.total_district_listings AS district_listings,

    n.neighbourhood AS top_neighbourhood,
    n.total_neighbourhood AS neighbourhood_listings,

    r.room_type AS top_room_type,
    r.total_room_type AS room_type_listings,

    p.property_type AS top_property_type,
    p.total_property_type AS property_type_listings

FROM d

LEFT JOIN n
    ON d.city = n.city
    AND n.rn = 1

LEFT JOIN r
    ON d.city = r.city
    AND r.rn = 1

LEFT JOIN p
    ON d.city = p.city
    AND p.rn = 1

WHERE d.rn = 1

ORDER BY d.city;

select 
max(review_scores_rating),min(review_scores_rating), count(review_scores_rating),SUM(review_scores_rating IS NULL),
avg(review_scores_rating)
FROM listings3;

WITH rating_frequency AS (
    SELECT
        city,
        review_scores_rating,
        COUNT(listing_id) AS frequency
    FROM listings3
    WHERE review_scores_rating IS NOT NULL
    GROUP BY city, review_scores_rating
),

ranked_ratings AS (
    SELECT
        city,
        review_scores_rating,
        frequency,
        RANK() OVER (
            PARTITION BY city
            ORDER BY frequency DESC
        ) AS rating_rank
    FROM rating_frequency
),

mode_ratings AS (
    SELECT
        city,
        review_scores_rating AS mode_rating,
        frequency AS mode_frequency
    FROM ranked_ratings
    WHERE rating_rank = 1
),

city_summary AS (
    SELECT
        city,
        COUNT(review_scores_rating) AS listing_with_rate,

        ROUND(
            COUNT(review_scores_rating) * 100.0 /
            COUNT(listing_id), 2
        ) AS percentage_with_rate,

        AVG(review_scores_rating) AS avg_rate,
        MAX(review_scores_rating) AS max_rate,
        MIN(review_scores_rating) AS min_rate

    FROM listings3
    GROUP BY city
)

SELECT
    cs.city,
    cs.listing_with_rate,
    CONCAT(cs.percentage_with_rate, '%') AS percentage_with_rate,
    ROUND(cs.avg_rate, 2) AS avg_rate,
    cs.max_rate,
    cs.min_rate,
    mr.mode_rating,
    mr.mode_frequency

FROM city_summary AS cs
JOIN mode_ratings AS mr
    ON cs.city = mr.city

ORDER BY cs.avg_rate DESC;

SELECT*
FROM LISTINGS3;


SELECT
    city,

    COUNT(review_scores_rating) AS total_rated_listings,

    CONCAT(
        ROUND(
            COUNT(review_scores_rating) * 100.0 /
            COUNT(listing_id), 2
        ), '%'
    ) AS percentage_with_rating,

    CONCAT(
        ROUND(
            SUM(CASE
                WHEN review_scores_rating = 100
                THEN 1 ELSE 0
            END) * 100.0 / COUNT(listing_id), 2
        ), '%'
    ) AS highest_rating_percentage,

    CONCAT(
        ROUND(
            SUM(CASE
                WHEN review_scores_rating >= 90
                AND review_scores_rating < 100
                THEN 1 ELSE 0
            END) * 100.0 / COUNT(listing_id), 2
        ), '%'
    ) AS high_rating_percentage,

    CONCAT(
        ROUND(
            SUM(CASE
                WHEN review_scores_rating >= 80
                AND review_scores_rating < 90
                THEN 1 ELSE 0
            END) * 100.0 / COUNT(listing_id), 2
        ), '%'
    ) AS medium_rating_percentage,

    CONCAT(
        ROUND(
            SUM(CASE
                WHEN review_scores_rating > 50
                AND review_scores_rating < 80
                THEN 1 ELSE 0
            END) * 100.0 / COUNT(listing_id), 2
        ), '%'
    ) AS low_rating_percentage,

    CONCAT(
        ROUND(
            SUM(CASE
                WHEN review_scores_rating <= 50
                THEN 1 ELSE 0
            END) * 100.0 / COUNT(listing_id), 2
        ), '%'
    ) AS lowest_rating_percentage

FROM listings3

GROUP BY city

ORDER BY Highest_rating_percentage desc;


SELECT
 room_type,city,
 count(review_scores_rating) as  total_room_review,
 avg(review_scores_rating) as avg_room_type,
  max(review_scores_rating) as max_room_rate,
 min(review_scores_rating) as min_room_rate
 from listings3 
  WHERE review_scores_rating IS NOT NULL
 group by city, room_type 
 order by room_type,avg_room_type desc
;
 
 
 with cte1 as(
SELECT
 property_type,city,
 count(review_scores_rating) as  total_property_review,
 avg(review_scores_rating) as avg_property_type,
  max(review_scores_rating) as max_property_rate,
 min(review_scores_rating) as min_property_rate
 from listings3 
 group by city, property_type 
 order by property_type,avg_property_type desc),
  
  cte2 as ( 
  select*,
  row_number()over(partition by city order by avg_property_type desc) as ranking
  from cte1)
  
  select
property_type,
city,
total_property_review,
avg_property_type,
max_property_rate,
min_property_rate
from cte2
 where ranking =1;
 
 select
 property_type,
avg(review_scores_rating) as avg_rate
from listings3
where property_type is not null
group by property_type
order by avg_rate desc;

select*
FROM listings3;


SELECT
    city,
    COUNT(listing_id) AS total_listings,
    ROUND(AVG(price), 2) AS avg_price
FROM listings3
WHERE price IS NOT NULL
GROUP BY city
ORDER BY avg_price DESC;

WITH price_median AS (
    SELECT
        city,
        price,
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY price)
        OVER (PARTITION BY city) AS median_price
    FROM listings3
    WHERE price IS NOT NULL
)

SELECT
    city,
    ROUND(MAX(median_price), 2) AS median_price
FROM price_median
GROUP BY city
ORDER BY median_price DESC;

SELECT DISTINCT city
FROM listings3
ORDER BY city;

CREATE TABLE city_currency (
    city VARCHAR(50) PRIMARY KEY,
    currency_code CHAR(3)
);

INSERT INTO city_currency (city, currency_code)
VALUES
('bangkok', 'THB'),
('cape town', 'ZAR'),
('hong kong', 'HKD'),
('istanbul', 'TRY'),
('mexico city', 'MXN'),
('new york', 'USD'),
('paris', 'EUR'),
('rio de janeiro', 'BRL'),
('rome', 'EUR'),
('sydney', 'AUD');

select*
From city_currency;

CREATE TABLE exchange_rates (
    currency_code CHAR(3) PRIMARY KEY,
    rate_usd_per_unit DECIMAL(12,6),
    rate_date DATE,
    source VARCHAR(150)
);

INSERT INTO exchange_rates
(currency_code, rate_usd_per_unit, rate_date, source)
VALUES
('EUR', 1.1228, '2019-12-31', 'UBC'),
('ZAR', 0.07138, '2019-12-31', 'UBC'),
('AUD', 0.7023, '2019-12-31', 'UBC'),
('BRL', 0.2488, '2019-12-31', 'UBC'),
('TRY', 0.1681, '2019-12-31', 'UBC'),
('THB', 0.03358, '2019-12-31', 'UBC'),
('MXN', 0.05299, '2019-12-31', 'UBC'),
('HKD', 0.1284, '2019-12-31', 'UBC'),
('USD', 1.0000, '2019-12-31', 'Reference');

select*
from exchange_rates;

SELECT
    l.city,
    cc.currency_code,
    er.rate_usd_per_unit,
    er.rate_date
FROM listings3 l
JOIN city_currency cc
    ON LOWER(TRIM(l.city)) = cc.city
JOIN exchange_rates er
    ON cc.currency_code = er.currency_code;
    
   SELECT
    l.city,
    l.price AS original_price,
    cc.currency_code,
    er.rate_usd_per_unit,
    ROUND(l.price * er.rate_usd_per_unit, 2) AS price_usd
FROM listings3 l
JOIN city_currency cc
    ON LOWER(TRIM(l.city)) = cc.city
JOIN exchange_rates er
    ON cc.currency_code = er.currency_code
WHERE l.price IS NOT NULL
LIMIT 20;

ALTER TABLE listings3
ADD COLUMN price_usd DECIMAL(12,2);

UPDATE listings3 l
JOIN city_currency cc
    ON LOWER(TRIM(l.city)) = cc.city
JOIN exchange_rates er
    ON cc.currency_code = er.currency_code
SET l.price_usd = ROUND(l.price * er.rate_usd_per_unit, 2)
WHERE l.price IS NOT NULL;

select *
from listings3;

SELECT
    city,
    COUNT(listing_id) AS total_listings,
    ROUND(AVG(price_usd), 2) AS avg_price_usd
FROM listings3
WHERE price_usd IS NOT NULL
GROUP BY city
ORDER BY avg_price_usd DESC;

USE airbnb;

SET GLOBAL local_infile = 1;



CREATE TABLE reviews (
    listing_id BIGINT,
    review_id BIGINT,
    `date` VARCHAR(50),
    reviewer_id BIGINT
);

LOAD DATA LOCAL INFILE 'C:/Users/HP/Downloads/Reviews.csv'
INTO TABLE reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(listing_id, review_id, `date`, reviewer_id);

SELECT COUNT(*) AS total_reviews
FROM reviews;

SELECT *
FROM reviews
LIMIT 10;

SELECT `date`
FROM reviews
WHERE `date` IS NOT NULL
AND STR_TO_DATE(`date`, '%Y-%m-%d') IS NULL;

UPDATE reviews
SET `date` = DATE_FORMAT(
    STR_TO_DATE(`date`, '%Y-%m-%d'),
    '%Y-%m-%d'
)
WHERE `date` IS NOT NULL;

ALTER TABLE reviews
MODIFY COLUMN `date` DATE;

WITH yearly AS (
    SELECT
        YEAR(`date`) AS year,
        COUNT(*) AS reviews
    FROM reviews
    WHERE `date` IS NOT NULL
    GROUP BY YEAR(`date`)
)

SELECT
    year,
    reviews,
    CONCAT(
        ROUND(
            (reviews - LAG(reviews) OVER (ORDER BY year))
            / LAG(reviews) OVER (ORDER BY year) * 100,
            2
        ),
        '%'
    ) AS growth_percentage

FROM yearly
ORDER BY year;


SELECT
    MONTH(`date`) AS review_month,
    MONTHNAME(`date`) AS month_name,
    COUNT(*) AS total_reviews
FROM reviews
WHERE `date` IS NOT NULL
GROUP BY
    MONTH(`date`),
    MONTHNAME(`date`)
ORDER BY review_month;


SELECT
    YEAR(`date`) AS review_year,
    MONTHNAME(`date`) AS review_month,
    COUNT(*) AS total_reviews
FROM reviews
WHERE `date` IS NOT NULL
GROUP BY
    YEAR(`date`),
    MONTH(`date`),
    MONTHNAME(`date`)
ORDER BY
    review_year,
    MONTH(`date`);
    
    SELECT
    YEAR(`date`) AS review_year,
    MONTHNAME(`date`) AS review_month,
    COUNT(*) AS total_reviews
FROM reviews
WHERE `date` IS NOT NULL
GROUP BY
    YEAR(`date`),
    MONTH(`date`),
    MONTHNAME(`date`)
ORDER BY total_reviews DESC
LIMIT 10;