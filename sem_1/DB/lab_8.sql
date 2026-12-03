USE moto_db;

SELECT "1. Motorcycles by speed category" AS info;
SELECT name, max_speed_kmh,
    CASE
        WHEN max_speed_kmh < 180 THEN 'Slow'
        WHEN max_speed_kmh <= 210 THEN 'Medium'
        ELSE 'Fast'
    END AS speed_category
FROM motorcycles;

SELECT "2. Amount moto by speed category" AS info;
SELECT 
    CASE
        WHEN max_speed_kmh < 180 THEN 'Slow'
        WHEN max_speed_kmh <= 210 THEN 'Medium'
        ELSE 'Fast'
    END AS speed_category,
    COUNT(*) AS amount
FROM motorcycles
GROUP BY speed_category;

SELECT "3. Motorcycles by price category" AS info;
SELECT name, price,
    CASE
        WHEN price < 200000 THEN 'Cheap'
        WHEN price <= 500000 THEN 'Medium'
        ELSE 'Expensive'
    END AS price_category
FROM motorcycles;


SELECT "4. Engines by volume category" AS info;
SELECT name, volume_cc,
    CASE
        WHEN volume_cc < 500 THEN 'Small'
        WHEN volume_cc <= 900 THEN 'Medium'
        ELSE 'Large'
    END AS volume_category
FROM engines;


SELECT "5. Discounts by amount" AS info;
SELECT id, amount,
    CASE
        WHEN amount = 0 THEN 'No discount'
        WHEN amount <= 10000 THEN 'Small discount'
        ELSE 'Large discount'
    END AS discount_category
FROM discounts;


SELECT "6. Guarantees by duration" AS info;
SELECT id, terms, duration_months,
    CASE
        WHEN duration_months < 12 THEN 'Short'
        WHEN duration_months <= 12 THEN 'Standard'
        ELSE 'Long'
    END AS guarantee_category
FROM guarantees;


SELECT "7. Motorcycle sale status" AS info;
SELECT m.id, m.name,
    CASE
        WHEN s.id IS NULL THEN 'Not sold'
        ELSE 'Sold'
    END AS sale_status
FROM motorcycles AS m
LEFT JOIN sales AS s ON m.id = s.motorcycle_id;


SELECT "8. Motorcycles compared to average price" AS info;
SELECT name, price,
    CASE
        WHEN price > (SELECT AVG(price) FROM motorcycles)
            THEN 'Above average'
        ELSE 'Average or below'
    END AS price_category
FROM motorcycles;


SELECT "9. Motorcycles sold by season" AS info;
SELECT m.name, s.sold_at,
    CASE
        WHEN MONTH(s.sold_at) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(s.sold_at) BETWEEN 3 AND 5 THEN 'Spring'
        WHEN MONTH(s.sold_at) BETWEEN 6 AND 8 THEN 'Summer'
        ELSE 'Autumn'
    END AS season
FROM sales AS s
INNER JOIN motorcycles AS m ON s.motorcycle_id = m.id
ORDER BY s.sold_at;


SELECT "10. Motorcycle color popularity" AS info;
SELECT c.name, COUNT(m.id) AS amount,
    CASE
        WHEN COUNT(m.id) = 0 THEN 'Unavailable'
        WHEN COUNT(m.id) <= 2 THEN 'Rare'
        ELSE 'Common'
    END AS color_category
FROM colors AS c
LEFT JOIN motorcycles AS m ON m.color_id = c.id
GROUP BY c.id, c.name
ORDER BY amount DESC;