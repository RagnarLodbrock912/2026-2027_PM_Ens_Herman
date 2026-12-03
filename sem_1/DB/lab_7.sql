USE moto_db;


SELECT "1. Motorcycles with max price" AS info;
SELECT name, price
FROM motorcycles
WHERE price = (
    SELECT MAX(price)
    FROM motorcycles
);

SELECT "2. Motorcycles with min price" AS info;
SELECT name, price
FROM motorcycles
WHERE price = (
    SELECT MIN(price)
    FROM motorcycles
);


SELECT "3. Motorcycles with price more than avg" AS info;
SELECT name, price
FROM motorcycles
WHERE price > (
    SELECT AVG(price)
    FROM motorcycles
);

SELECT "4. Motorcycles costing over 10% of total price" AS info;
SELECT name, price
FROM motorcycles
WHERE price > 0.10 * (
    SELECT SUM(price)
    FROM motorcycles
);

SELECT "5. Colors with more motorcycles than blue" AS info;
SELECT color_id, COUNT(*) AS amount
FROM motorcycles
GROUP BY color_id
HAVING COUNT(*) > (
    SELECT COUNT(*)
    FROM motorcycles AS m
    INNER JOIN colors AS c ON m.color_id = c.id
    WHERE c.name = "blue"
);

SELECT "6. Motorcycles with engine volume more than 900" AS info;
SELECT id, name FROM motorcycles 
WHERE engine_id IN (
    SELECT id
    FROM engines
    WHERE volume_cc > 900
);

SELECT "7. Motorcycles with engine volume up to 900" AS info;
SELECT id, name FROM motorcycles 
WHERE engine_id NOT IN (
    SELECT id
    FROM engines
    WHERE volume_cc > 900
);


SELECT "8. Sold sport motorcycyles" AS info;
SELECT id, name 
FROM motorcycles
WHERE id IN (
    SELECT s.motorcycle_id
    FROM sales s
    INNER JOIN motorcycles m
        ON s.motorcycle_id = m.id
    INNER JOIN motorcycle_types t
        ON m.motorcycle_type_id = t.id
    WHERE t.name = 'sport'
);

SELECT "9. Motorcycles more expensive than any blue motorcycle" AS info;
SELECT id, name, price
FROM motorcycles
WHERE price > ANY (
    SELECT price
    FROM motorcycles
    WHERE color_id = 3
);

SELECT "10. Sold motorcycles" AS info;

SELECT m.id, m.name
FROM motorcycles AS m
WHERE EXISTS (
    SELECT 1
    FROM sales AS s
    WHERE s.motorcycle_id = m.id
);

SELECT "11. Red or blue motorcycles" AS info;
SELECT id, name FROM motorcycles
WHERE color_id = 4
UNION
SELECT id, name FROM motorcycles
WHERE color_id = 3;

SELECT "12. Fast or expensive moto" AS info;
SELECT id, name FROM motorcycles
WHERE max_speed_kmh >= (
    SELECT AVG(max_speed_kmh)
    FROM motorcycles
)
UNION ALL
SELECT id, name FROM motorcycles
WHERE price >= (
    SELECT AVG(price)
    FROM motorcycles
);

SELECT "13. Fast and expensive moto" AS info;
SELECT id, name FROM motorcycles
WHERE max_speed_kmh >= (
    SELECT AVG(max_speed_kmh)
    FROM motorcycles
)
INTERSECT
SELECT id, name FROM motorcycles
WHERE price >= (
    SELECT AVG(price)
    FROM motorcycles
);

SELECT "14. Fast and NOT expensive moto" AS info;
SELECT id, name FROM motorcycles
WHERE max_speed_kmh >= (
    SELECT AVG(max_speed_kmh)
    FROM motorcycles
)
EXCEPT
SELECT id, name FROM motorcycles
WHERE price >= (
    SELECT AVG(price)
    FROM motorcycles
);

SELECT "15. Unsold motorcycles" AS info;

SELECT id, name FROM motorcycles
EXCEPT
SELECT m.id, m.name FROM motorcycles AS m
INNER JOIN sales AS s ON m.id = s.motorcycle_id;