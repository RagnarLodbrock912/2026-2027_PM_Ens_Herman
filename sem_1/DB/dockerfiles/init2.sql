USE example_db;

CREATE TABLE engines (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    volume_cc SMALLINT UNSIGNED NOT NULL COMMENT 'Engine volume in cubic centimetres',

    CONSTRAINT pk_engines PRIMARY KEY (id),
    CONSTRAINT uq_engines_name_volume UNIQUE (name, volume_cc),
    CONSTRAINT chk_engines_volume CHECK (volume_cc > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE colors (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,

    CONSTRAINT pk_colors PRIMARY KEY (id),
    CONSTRAINT uq_colors_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE motorcycle_types (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,

    CONSTRAINT pk_motorcycle_types PRIMARY KEY (id),
    CONSTRAINT uq_motorcycle_types_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE guarantees (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    terms VARCHAR(512) NOT NULL,
    duration_months SMALLINT UNSIGNED NOT NULL,

    CONSTRAINT pk_guarantees PRIMARY KEY (id),
    CONSTRAINT chk_guarantees_duration CHECK (duration_months > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE discounts (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    amount DECIMAL(12, 2) UNSIGNED NOT NULL,

    CONSTRAINT pk_discounts PRIMARY KEY (id),
    CONSTRAINT chk_discounts_amount CHECK (amount >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE motorcycles (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    max_speed_kmh SMALLINT UNSIGNED NOT NULL,
    price DECIMAL(12, 2) UNSIGNED NOT NULL,
    engine_id BIGINT UNSIGNED NOT NULL,
    color_id BIGINT UNSIGNED NOT NULL,
    motorcycle_type_id BIGINT UNSIGNED NOT NULL,

    CONSTRAINT pk_motorcycles PRIMARY KEY (id),
    CONSTRAINT chk_motorcycles_speed CHECK (max_speed_kmh > 0),
    CONSTRAINT chk_motorcycles_price CHECK (price > 0),
    CONSTRAINT fk_motorcycles_engine FOREIGN KEY (engine_id)
        REFERENCES engines (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_motorcycles_color FOREIGN KEY (color_id)
        REFERENCES colors (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_motorcycles_type FOREIGN KEY (motorcycle_type_id)
        REFERENCES motorcycle_types (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_motorcycles_engine_id (engine_id),
    INDEX idx_motorcycles_color_id (color_id),
    INDEX idx_motorcycles_type_id (motorcycle_type_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE sales (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    motorcycle_id BIGINT UNSIGNED NOT NULL,
    sold_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    price DECIMAL(12, 2) UNSIGNED NOT NULL,
    discount_id BIGINT UNSIGNED NULL,
    guarantee_id BIGINT UNSIGNED NOT NULL,

    CONSTRAINT pk_sales PRIMARY KEY (id),
    CONSTRAINT chk_sales_price CHECK (price >= 0),
    CONSTRAINT fk_sales_motorcycle FOREIGN KEY (motorcycle_id)
        REFERENCES motorcycles (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_sales_discount FOREIGN KEY (discount_id)
        REFERENCES discounts (id) ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_sales_guarantee FOREIGN KEY (guarantee_id)
        REFERENCES guarantees (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_sales_motorcycle_id (motorcycle_id),
    INDEX idx_sales_discount_id (discount_id),
    INDEX idx_sales_guarantee_id (guarantee_id),
    INDEX idx_sales_sold_at (sold_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SHOW TABLES;


-- lab_4

INSERT INTO engines (name, volume_cc) VALUES 
("V-Twin", 1000), 
("ER400BE", 399),
("CP2", 689),
("Testastretta", 937),
("Boxer", 1170),
("Parallel Twin", 648),
("Ironhead", 883);

SELECT * FROM engines;

INSERT INTO colors (name) VALUES
("green"),
("black"),
("blue"),
("red"),
("white"),
("gray");

SELECT * FROM colors;

INSERT INTO motorcycle_types (name) VALUES
("chopper"),
("sport"),
("naked"),
("classic");

SELECT * FROM motorcycle_types;

INSERT INTO guarantees (terms, duration_months) VALUES
("Guarantee on engine and wheels", 12),
("Full motorcycle guarantee", 24),
("Guarantee on engine", 6);

SELECT * FROM guarantees;

INSERT INTO discounts (amount) VALUES
(0),
(1000),
(5000),
(10000),
(20000),
(30000);

SELECT * FROM discounts;

INSERT INTO motorcycles 
(name, max_speed_kmh, price, engine_id, color_id, motorcycle_type_id)
VALUES
("Harley Davidson Sportster", 170, 600000, 1, 2, 1),
("Kawasaki Ninja 400", 190, 400000, 2, 1, 2),
("Yamaha MT-07", 210, 350000, 3, 3, 3),
("Ducati Monster", 240, 550000, 4, 4, 3),
("BMW R nineT", 200, 650000, 5, 6, 4),
("Royal Enfield Interceptor 650", 170, 250000, 6, 5, 4);

SELECT * FROM motorcycles;

INSERT INTO sales (motorcycle_id, price, discount_id, guarantee_id)
VALUES
(1, 600000, 1, 1),
(2, 399000, 2, 2),
(3, 345000, 3, 1),
(4, 540000, 4, 2),
(5, 630000, 5, 3);

SELECT * FROM sales;

UPDATE motorcycles
SET price = 599999
WHERE id = 1;

SELECT * FROM motorcycles;

UPDATE engines
SET name = "Evolution / Evo"
WHERE id = 1;

SELECT * FROM engines;

UPDATE motorcycles
SET price = price * 1.10
WHERE engine_id IN (
    SELECT id
    FROM engines
    WHERE volume_cc > 900
);

SELECT * FROM motorcycles;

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

UPDATE motorcycles
SET price = price * 0.95
WHERE color_id IN (
    SELECT id FROM colors
    WHERE name = "blue"
);

SELECT * FROM motorcycles;

DELETE FROM discounts
WHERE amount >= 25000;

SELECT * FROM discounts;

DELETE FROM engines
WHERE volume_cc = 883;

SELECT * FROM engines;

DELETE FROM sales
WHERE motorcycle_id IN (
    SELECT m.id FROM motorcycles m
    WHERE color_id = ( 
        SELECT id FROM colors 
        WHERE name="red"
        )
);

SELECT * FROM sales;

DELETE FROM sales
WHERE motorcycle_id IN (
    SELECT m.id FROM motorcycles m
    INNER JOIN colors c ON m.color_id = c.id
    WHERE c.name = "green"
);

SELECT * FROM sales;


DELETE FROM motorcycles
WHERE id NOT IN (
    SELECT motorcycle_id FROM sales
);

SELECT * FROM motorcycles;