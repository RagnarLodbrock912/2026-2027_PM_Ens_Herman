USE moto_db;


SELECT '1. All motorcycles' AS info;
SELECT * FROM motorcycles;

SELECT '2. All engines' AS info;
SELECT * FROM engines;

SELECT '3. All discounts' AS info;
SELECT * FROM discounts;

SELECT '4. All colors' AS info;
SELECT * FROM colors;

SELECT '5. All sales' AS info;
SELECT * FROM sales;

SELECT '6. All motorcycle types' AS info;
SELECT * FROM motorcycle_types;

SELECT '7. All guarantees' AS info;
SELECT * FROM guarantees;


SELECT '8. Update motorcycle price by ID' AS info;

UPDATE motorcycles
SET price = 599999
WHERE id = 1;

SELECT * FROM motorcycles;


SELECT '9. Update engine name by ID' AS info;

UPDATE engines
SET name = "Evolution / Evo"
WHERE id = 1;

SELECT * FROM engines;


SELECT '10. Increase price by 10% for engines over 900 cc' AS info;

UPDATE motorcycles
SET price = price * 1.10
WHERE engine_id IN (
    SELECT id
    FROM engines
    WHERE volume_cc > 900
);

SELECT * FROM motorcycles;


SELECT '11. Increase discounts for sport motorcycles by 500' AS info;

UPDATE discounts
SET amount = amount + 500
WHERE id IN (
    SELECT s.discount_id
    FROM sales s
    INNER JOIN motorcycles m
        ON s.motorcycle_id = m.id
    INNER JOIN motorcycle_types t
        ON m.motorcycle_type_id = t.id
    WHERE t.name = 'sport'
);

SELECT * FROM discounts;


SELECT '12. Decrease price of blue motorcycles by 5%' AS info;

UPDATE motorcycles
SET price = price * 0.95
WHERE color_id IN (
    SELECT id FROM colors
    WHERE name = "blue"
);

SELECT * FROM motorcycles;


SELECT '13. Delete discounts greater than or equal to 25000' AS info;

DELETE FROM discounts
WHERE amount >= 25000;

SELECT * FROM discounts;


SELECT '14. Delete engines with volume of 883 cc' AS info;

DELETE FROM engines
WHERE volume_cc = 883;

SELECT * FROM engines;


SELECT '15. Delete sales of red motorcycles' AS info;

DELETE FROM sales
WHERE motorcycle_id IN (
    SELECT m.id FROM motorcycles m
    WHERE color_id = (
        SELECT id FROM colors
        WHERE name = "red"
    )
);

SELECT * FROM sales;


SELECT '16. Delete sales of green motorcycles' AS info;

DELETE FROM sales
WHERE motorcycle_id IN (
    SELECT m.id FROM motorcycles m
    INNER JOIN colors c ON m.color_id = c.id
    WHERE c.name = "green"
);

SELECT * FROM sales;


SELECT '17. Delete motorcycles without sales' AS info;

DELETE FROM motorcycles
WHERE id NOT IN (
    SELECT motorcycle_id FROM sales
);

SELECT * FROM motorcycles;