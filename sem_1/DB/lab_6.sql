USE moto_db;

SELECT "1. Amount moto by color" AS info;
SELECT color_id, COUNT(*) AS amount
FROM motorcycles
GROUP BY color_id;

SELECT "2. Amount moto by kmh beetwen 190 and 210" AS info;
SELECT max_speed_kmh, COUNT(*) AS amount
FROM motorcycles
WHERE max_speed_kmh BETWEEN 190 AND 210
GROUP BY max_speed_kmh;

SELECT "3. Amount moto by engine volume" AS info;
SELECT e.name, e.volume_cc, COUNT(*) AS amount
FROM motorcycles AS m
INNER JOIN engines AS e ON m.engine_id = e.id
GROUP BY e.name, e.volume_cc
ORDER BY e.volume_cc;

SELECT "4. Sold moto with same discount" AS info;
SELECT discount_id, SUM(price) as total_price
FROM sales
GROUP BY discount_id
HAVING total_price > 700000;


SELECT "5. Minimum price by color" AS info;
SELECT color_id, MIN(price) AS min_price
FROM motorcycles
GROUP BY color_id;


SELECT "6. Maximum speed by motorcycle type" AS info;
SELECT motorcycle_type_id, MAX(max_speed_kmh) AS max_speed
FROM motorcycles
GROUP BY motorcycle_type_id;


SELECT "7. Average price by motorcycle type" AS info;
SELECT motorcycle_type_id, AVG(price) AS avg_price
FROM motorcycles
GROUP BY motorcycle_type_id;


SELECT "8. Sales amount by month" AS info;
SELECT MONTH(sold_at) AS month, COUNT(*) AS amount
FROM sales
GROUP BY MONTH(sold_at)
ORDER BY amount DESC;


SELECT "9. Average price by color for fast motorcycles" AS info;
SELECT color_id, AVG(price) AS avg_price
FROM motorcycles
WHERE max_speed_kmh >= 190
GROUP BY color_id
ORDER BY avg_price DESC;


SELECT "10. Motorcycle types with more than one fast motorcycle" AS info;
SELECT motorcycle_type_id, COUNT(*) AS amount
FROM motorcycles
WHERE max_speed_kmh >= 170
GROUP BY motorcycle_type_id
HAVING amount > 1;