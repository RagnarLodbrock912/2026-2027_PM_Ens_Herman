USE moto_db;

SELECT '1. All motorcycles' AS info;
SELECT * FROM motorcycles;


SELECT '2. First 5 motorcycles' AS info;
SELECT name, max_speed_kmh
FROM motorcycles
LIMIT 5;


SELECT '3. Unique colors' AS info;
SELECT DISTINCT name FROM colors;


SELECT '4. Number of motorcycle types' AS info;
SELECT count(*) FROM motorcycle_types;


SELECT '5. Number of motorcycles with specified speed' AS info;
SELECT count(max_speed_kmh) FROM motorcycles;


SELECT '6. Number of unique maximum speeds' AS info;
SELECT count(DISTINCT max_speed_kmh) FROM motorcycles;


SELECT '7. Minimum speed' AS info;
SELECT min(max_speed_kmh) FROM motorcycles;


SELECT '8. Maximum speed' AS info;
SELECT max(max_speed_kmh) FROM motorcycles;


SELECT '9. Average speed' AS info;
SELECT avg(max_speed_kmh) FROM motorcycles;


SELECT '10. Sum of speed and price' AS info;
SELECT max_speed_kmh + price AS speed_price_sum
FROM motorcycles;


SELECT '11. Price per km/h' AS info;
SELECT name, price * 100 / max_speed_kmh AS price_for_100_kmh
FROM motorcycles;


SELECT '12. Guarantee terms in lowercase' AS info;
SELECT lower(terms) FROM guarantees;


SELECT '13. Length of motorcycle names' AS info;
SELECT name, char_length(name) AS name_length
FROM motorcycles;


SELECT '14. Motorcycles with speed >= 200 km/h' AS info;
SELECT id, name
FROM motorcycles
WHERE max_speed_kmh >= 200;


SELECT '15. Motorcycles with speed < 200 km/h' AS info;
SELECT id, name
FROM motorcycles
WHERE max_speed_kmh < 200;

SELECT '16. Sold motorcycles' AS info;
SELECT m.name, s.sold_at FROM motorcycles as m
INNER JOIN sales AS s ON m.id = s.motorcycle_id;

SELECT '17. Sold motorcycles and all moto' AS info;
SELECT m.name, s.sold_at FROM motorcycles as m
LEFT JOIN sales AS s ON m.id = s.motorcycle_id;

SELECT '18. Sold motorcycles at february' AS info;
SELECT m.name, s.sold_at FROM motorcycles as m
RIGHT JOIN sales AS s ON m.id = s.motorcycle_id
WHERE month(sold_at) = 2;

SELECT '19. Sold motorcycles between april and september' AS info;
SELECT m.name, s.sold_at, s.price FROM motorcycles as m
RIGHT JOIN sales AS s ON m.id = s.motorcycle_id
WHERE month(sold_at) BETWEEN 4 AND 9
ORDER BY s.price;

SELECT '20. Motorcycles with speed between 190 and 210' AS info;
SELECT id, name FROM motorcycles
WHERE max_speed_kmh BETWEEN 190 AND 210
ORDER BY max_speed_kmh;

SELECT '21. Total motorcycle price' AS info;
SELECT sum(price) AS total_price
FROM motorcycles;


SELECT '22. Motorcycles and engines' AS info;
SELECT m.name, e.name AS engine_name
FROM motorcycles AS m, engines AS e
WHERE m.engine_id = e.id
AND e.volume_cc > 500
ORDER BY e.volume_cc DESC, m.price ASC;


SELECT '23. Motorcycles filtered by speed and price' AS info;
SELECT name, price, max_speed_kmh
FROM motorcycles
WHERE (max_speed_kmh NOT BETWEEN 190 AND 210
AND price != 600000)
OR color_id IN (1, 2);


SELECT '24. Motorcycles filtered by name and color' AS info;
SELECT name, price
FROM motorcycles
WHERE name LIKE '%a%'
AND color_id NOT IN (1, 3)
AND price IS NOT NULL;


SELECT '25. Unsold motorcycles' AS info;
SELECT m.name, s.sold_at
FROM motorcycles AS m
LEFT JOIN sales AS s ON m.id = s.motorcycle_id
WHERE s.motorcycle_id IS NULL;