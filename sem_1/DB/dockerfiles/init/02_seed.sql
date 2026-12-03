USE moto_db;

INSERT INTO engines (name, volume_cc) VALUES 
("V-Twin", 1000), 
("ER400BE", 399),
("CP2", 689),
("Testastretta", 937),
("Boxer", 1170),
("Parallel Twin", 648),
("Ironhead", 883),
("CP3", 890),
("LC8", 1301),
("Inline Four", 999);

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
("Guarantee on engine", 6),
("Extended motorcycle guarantee", 36);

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
("Royal Enfield Interceptor 650", 170, 250000, 6, 5, 4),
("Yamaha MT-09", 225, 450000, 8, 3, 3),
("Yamaha R7", 220, 420000, 3, 2, 2),
("KTM 1290 Super Duke R", 280, 750000, 9, 2, 3),
("Kawasaki Ninja 400 ABS", 190, 410000, 2, 2, 2),
("Ducati SuperSport 950", 250, 620000, 4, 5, 2),
("BMW R nineT Pure", 200, 580000, 5, 2, 4),
("Royal Enfield Continental GT 650", 170, 270000, 6, 4, 4),
("Harley Davidson Iron 1200", 180, 570000, 1, 6, 1),
("Yamaha XSR700", 200, 380000, 3, 5, 4);

INSERT INTO sales
(motorcycle_id, sold_at, price, discount_id, guarantee_id)
VALUES
(1, "2026-01-15 10:30:00", 600000, 1, 1),
(2, "2026-02-20 12:00:00", 399000, 2, 2),
(3, "2026-03-10 14:15:00", 345000, 3, 1),
(4, "2026-04-05 11:45:00", 540000, 4, 2),
(5, "2026-05-18 16:20:00", 630000, 5, 3),
(7, "2026-06-12 09:30:00", 450000, NULL, 2),
(8, "2026-07-25 13:00:00", 415000, 3, 1),
(9, "2026-08-14 15:30:00", 730000, 5, 4),
(11, "2026-09-08 10:00:00", 620000, NULL, 2),
(13, "2026-10-22 17:15:00", 260000, 4, 3);