-- =============================================
-- Swiggy Data Analysis (PostgreSQL)
-- =============================================

-- 1. Create table (import your CSV data after this step)
CREATE TABLE swiggy (
    State           VARCHAR(80),
    City            VARCHAR(80),
    Order_Date      DATE,
    Restaurant_Name TEXT,
    Location        VARCHAR(80),
    Category        VARCHAR(80),
    Dish_Name       TEXT,
    Price_INR       NUMERIC(10,2),
    Rating          NUMERIC(10,2),
    Rating_Count    INT
);

-- 2. Backup table (all work is done on this copy)
CREATE TABLE backup_swiggy AS SELECT * FROM swiggy;

-- =============================================
-- Data Cleaning
-- =============================================

-- Null value check
SELECT * FROM backup_swiggy
WHERE state IS NULL OR city IS NULL OR order_date IS NULL
   OR restaurant_name IS NULL OR location IS NULL OR category IS NULL
   OR dish_name IS NULL OR price_inr IS NULL OR rating IS NULL
   OR rating_count IS NULL;

-- Trim spaces and standardize text case
UPDATE backup_swiggy
SET state           = INITCAP(TRIM(state)),
    city            = INITCAP(TRIM(city)),
    restaurant_name = INITCAP(TRIM(restaurant_name)),
    location        = INITCAP(TRIM(location)),
    category        = INITCAP(TRIM(category)),
    dish_name       = INITCAP(TRIM(dish_name));

-- Delete duplicates
WITH duplicate AS (
    SELECT ctid,
           ROW_NUMBER() OVER (
               PARTITION BY state, city, order_date, restaurant_name, location,
                            category, dish_name, price_inr, rating, rating_count
               ORDER BY ctid
           ) AS rn
    FROM backup_swiggy
)
DELETE FROM backup_swiggy
WHERE ctid IN (SELECT ctid FROM duplicate WHERE rn > 1);

-- =============================================
-- Business Requirements (BRD)
-- =============================================

-- 1. Total number of records/orders
SELECT COUNT(*) AS total_orders FROM backup_swiggy;

-- 2. Total unique states
SELECT COUNT(DISTINCT state) AS total_states FROM backup_swiggy;

-- 3. Total unique cities
SELECT COUNT(DISTINCT city) AS total_cities FROM backup_swiggy;

-- 4. Unique restaurants in each city
SELECT city, COUNT(DISTINCT restaurant_name) AS restaurant_count
FROM backup_swiggy
GROUP BY city
ORDER BY restaurant_count DESC;

-- 5. Top 10 restaurants by number of orders
SELECT restaurant_name, COUNT(*) AS total_orders
FROM backup_swiggy
GROUP BY restaurant_name
ORDER BY total_orders DESC
LIMIT 10;

-- 6. Average price of all dishes
SELECT ROUND(AVG(price_inr), 2) AS avg_price FROM backup_swiggy;

-- 7. Most expensive dish with restaurant name
SELECT dish_name, restaurant_name, price_inr
FROM backup_swiggy
ORDER BY price_inr DESC NULLS LAST
LIMIT 1;

-- 8. Cheapest dish with restaurant name
SELECT dish_name, restaurant_name, price_inr
FROM backup_swiggy
ORDER BY price_inr ASC
LIMIT 1;

-- 9. Most popular food category by number of records
SELECT category, COUNT(*) AS total_records
FROM backup_swiggy
GROUP BY category
ORDER BY total_records DESC
LIMIT 1;

-- 10. Average dish price per category
SELECT category, ROUND(AVG(price_inr), 2) AS avg_price
FROM backup_swiggy
GROUP BY category;

-- 11. Restaurants with average rating of 4 or above
SELECT restaurant_name, ROUND(AVG(rating), 2) AS avg_rating
FROM backup_swiggy
GROUP BY restaurant_name
HAVING AVG(rating) >= 4;

-- 12. Top 10 highest-rated restaurants
SELECT restaurant_name, ROUND(AVG(rating), 2) AS avg_rating
FROM backup_swiggy
GROUP BY restaurant_name
ORDER BY AVG(rating) DESC NULLS LAST
LIMIT 10;

-- 13. Average rating per city
SELECT city, ROUND(AVG(rating), 2) AS avg_rating
FROM backup_swiggy
GROUP BY city
ORDER BY avg_rating DESC;

-- 14. Top 10 restaurants by total rating count
SELECT restaurant_name, SUM(rating_count) AS total_rating_count
FROM backup_swiggy
GROUP BY restaurant_name
ORDER BY total_rating_count DESC NULLS LAST
LIMIT 10;

-- 15. Number of dishes priced above ₹500
SELECT COUNT(dish_name) AS dishes_above_500
FROM backup_swiggy
WHERE price_inr > 500;

-- 16. Categories with average price below ₹200
SELECT category, ROUND(AVG(price_inr), 2) AS avg_price
FROM backup_swiggy
GROUP BY category
HAVING AVG(price_inr) < 200
ORDER BY avg_price;

-- 17. Cities and unique restaurants in each state
SELECT state,
       COUNT(DISTINCT city) AS unique_cities,
       COUNT(DISTINCT restaurant_name) AS unique_restaurants
FROM backup_swiggy
GROUP BY state;

-- 18. Month-wise number of orders
SELECT TO_CHAR(order_date, 'YYYY-MM') AS order_month, COUNT(*) AS total_orders
FROM backup_swiggy
GROUP BY order_month
ORDER BY order_month;

-- 19. Top 10 dishes available in the most restaurants
SELECT dish_name, COUNT(DISTINCT restaurant_name) AS restaurant_count
FROM backup_swiggy
GROUP BY dish_name
ORDER BY restaurant_count DESC
LIMIT 10;

-- 20. Dishes rated 4+ and priced below ₹300
SELECT dish_name, rating, price_inr
FROM backup_swiggy
WHERE rating >= 4 AND price_inr < 300;

-- 21. Category with the highest average rating
SELECT category, ROUND(AVG(rating), 2) AS avg_rating
FROM backup_swiggy
GROUP BY category
ORDER BY AVG(rating) DESC NULLS LAST
LIMIT 1;

-- 22. Top 10 cities by average dish price
SELECT city, ROUND(AVG(price_inr), 2) AS avg_price
FROM backup_swiggy
GROUP BY city
ORDER BY avg_price DESC
LIMIT 10;

-- 23. Top 10 restaurants rated 4+ with the highest rating count
SELECT restaurant_name,
       ROUND(AVG(rating), 2) AS avg_rating,
       SUM(rating_count) AS total_rating_count
FROM backup_swiggy
GROUP BY restaurant_name
HAVING AVG(rating) >= 4
ORDER BY total_rating_count DESC NULLS LAST
LIMIT 10;

-- 24. State-wise average dish price
SELECT state, ROUND(AVG(price_inr), 2) AS avg_price
FROM backup_swiggy
GROUP BY state;

-- 25. Top 10 dishes by average rating (at least 5 records)
SELECT dish_name, ROUND(AVG(rating), 2) AS avg_rating, COUNT(*) AS total_records
FROM backup_swiggy
GROUP BY dish_name
HAVING COUNT(*) >= 5
ORDER BY AVG(rating) DESC NULLS LAST
LIMIT 10;
