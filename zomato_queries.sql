-- Query 1: Top 10 Areas by Number of Restaurants
SELECT `listed_in(city)` AS city,
       COUNT(*) AS total_restaurants
FROM zomato_db.zomato
GROUP BY `listed_in(city)`
ORDER BY total_restaurants DESC
LIMIT 10;

-- Query 2: Online Order vs Rating
SELECT online_order,
       ROUND(AVG(rate), 2) AS avg_rating,
       COUNT(*) AS total_restaurants
FROM zomato_db.zomato
GROUP BY online_order;

-- Query 3: Restaurant Type vs Rating
SELECT `listed_in(type)` AS restaurant_type,
       ROUND(AVG(rate), 2) AS avg_rating,
       COUNT(*) AS total
FROM zomato_db.zomato
GROUP BY `listed_in(type)`
ORDER BY avg_rating DESC;

-- Query 4: Average Cost by Area
SELECT `listed_in(city)` AS city,
       ROUND(AVG(`approx_cost(for two people)`), 0) AS avg_cost
FROM zomato_db.zomato
WHERE `approx_cost(for two people)` IS NOT NULL
GROUP BY `listed_in(city)`
ORDER BY avg_cost DESC
LIMIT 10;

-- Query 5: Budget vs Premium Restaurants
SELECT
  CASE
    WHEN `approx_cost(for two people)` < 300 THEN 'Budget'
    WHEN `approx_cost(for two people)` BETWEEN 300 AND 700 THEN 'Mid Range'
    ELSE 'Premium'
  END AS price_category,
  COUNT(*) AS total,
  ROUND(AVG(rate), 2) AS avg_rating
FROM zomato_db.zomato
GROUP BY price_category
ORDER BY avg_rating DESC;