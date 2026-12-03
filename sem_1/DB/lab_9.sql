USE moto_db;

SELECT "1. Avg price of all moto" AS info;
SELECT id, name, price,
AVG(price) OVER () as avg_price
FROM motorcycles
ORDER BY price;

SELECT "2. Avg price of all moto by color" AS info;
SELECT DISTINCT  color_id,
AVG(price) OVER(PARTITION BY color_id) as avg_price_by_color
FROM motorcycles;

SELECT "3. Min price by type" AS info;
SELECT DISTINCT motorcycle_type_id,
MIN(price) OVER(PARTITION BY motorcycle_type_id) AS min_price_over_type
FROM motorcycles;

SELECT "4. Max speed by type" AS info;
SELECT DISTINCT motorcycle_type_id,
MAX(max_speed_kmh) OVER(PARTITION BY motorcycle_type_id) AS max_speed_kmh_over_type
FROM motorcycles;

SELECT "5. Count moto by color" AS info;
SELECT DISTINCT color_id,
COUNT(color_id) OVER(PARTITION BY color_id) as color_count
FROM motorcycles;

SELECT "6. Total price by motorcycle type" AS info;
SELECT DISTINCT motorcycle_type_id,
SUM(price) OVER(PARTITION BY motorcycle_type_id) AS total_price
FROM motorcycles;


SELECT "7. Motorcycles speed ranking" AS info;
SELECT id, name, max_speed_kmh,
RANK() OVER(ORDER BY max_speed_kmh DESC) AS speed_rank
FROM motorcycles;


SELECT "8. Motorcycle numbering by price" AS info;
SELECT id, name, price,
ROW_NUMBER() OVER(ORDER BY price DESC, id) AS row_num
FROM motorcycles;


SELECT "9. Price difference with previous motorcycle" AS info;
SELECT id, name, price,
LAG(price) OVER(ORDER BY price, id) AS previous_price,
price - LAG(price) OVER(ORDER BY price, id) AS price_difference
FROM motorcycles;


SELECT "10. Cumulative sales price" AS info;
SELECT id, sold_at, price,
SUM(price) OVER(
    ORDER BY sold_at, id
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS cumulative_price
FROM sales;