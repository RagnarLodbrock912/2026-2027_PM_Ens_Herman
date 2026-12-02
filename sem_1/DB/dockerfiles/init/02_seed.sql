USE moto_db;

INSERT INTO engines (name, volume_cc) VALUES 
("V-Twin", 1000), 
("ER400BE", 399),
("CP2", 689),
("Testastretta", 937),
("Boxer", 1170),
("Parallel Twin", 648),
("Ironhead", 883);

INSERT INTO colors (name) VALUES
("green"),
("black"),
("blue"),
("red"),
("white"),
("gray");

INSERT INTO motorcycle_types (name) VALUES
("chopper"),
("sport"),
("naked"),
("classic");

INSERT INTO guarantees (terms, duration_months) VALUES
("Guarantee on engine and wheels", 12),
("Full motorcycle guarantee", 24),
("Guarantee on engine", 6);

INSERT INTO discounts (amount) VALUES
(0),
(1000),
(5000),
(10000),
(20000),
(30000);

INSERT INTO motorcycles 
(name, max_speed_kmh, price, engine_id, color_id, motorcycle_type_id)
VALUES
("Harley Davidson Sportster", 170, 600000, 1, 2, 1),
("Kawasaki Ninja 400", 190, 400000, 2, 1, 2),
("Yamaha MT-07", 210, 350000, 3, 3, 3),
("Ducati Monster", 240, 550000, 4, 4, 3),
("BMW R nineT", 200, 650000, 5, 6, 4),
("Royal Enfield Interceptor 650", 170, 250000, 6, 5, 4);

INSERT INTO sales (motorcycle_id, price, discount_id, guarantee_id)
VALUES
(1, 600000, 1, 1),
(2, 399000, 2, 2),
(3, 345000, 3, 1),
(4, 540000, 4, 2),
(5, 630000, 5, 3);