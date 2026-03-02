CREATE DATABASE Statistics_Measles_Cases;
USE Statistics_Measles_Cases;
CREATE TABLE Measles_Cases(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    State VARCHAR(100),
    report_date DATE,
    confirm_cases INT,
	confirm_suspected INT,
    age_group VARCHAR(50)
);

SELECT * FROM Measles_Cases;

INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected) VALUES ("Jalisco", "2026-01-10", 3, 5);

UPDATE Measles_Cases SET age_group="19-40" WHERE ID=1;
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Chihuahua", "2026-01-09", 10, 20, "40+");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Chiapas", "2026-01-10", 20, 20, "6-18");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Aguascalientes", "2026-01-10", 30, 50, "0-5");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Aguascalientes", "2025-12-10", 30, 150, "6-18");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Ciudad de México", "2025-12-10", 40, 120, "6-18");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Chiapas", "2025-12-14", 30, 80, "19-40");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Colima", "2025-12-14", 40, 90, "40+");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Nayarit", "2025-12-14", 10, 50, "6-18");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Tabasco", "2025-12-10", 30, 120, "40+");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Tabasco", "2025-12-12", 20, 100, "6-18");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Sinaloa", "2025-11-30", 20, 110, "19-40");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Jalisco", "2025-12-10", 10, 23, "40+");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Colima", "2025-12-14", 1, 9, "19-40");
INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Sinaloa", "2025-12-16", 3, 12, "0-5");

UPDATE Measles_Cases SET State="Colima", report_date="2025-12-16", confirm_cases=5, confirm_suspected=20, age_group="0-5" WHERE ID=14;

INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ("Jalisco", "2025-12-10", 10, 23, "40+");

INSERT INTO Measles_Cases(State, report_date, confirm_cases, confirm_suspected, age_group) VALUES ('CDMX','2026-01-03',12,18,'0-5'),
('Jalisco','2026-01-04',15,20,'6-18'),
('Nuevo León','2026-01-05',10,14,'0-5'),
('Chihuahua','2026-01-06',18,22,'19-40'),
('Chiapas','2026-01-07',8,11,'0-5'),

('CDMX','2026-01-10',14,19,'6-18'),
('Jalisco','2026-01-11',18,24,'19-40'),
('Nuevo León','2026-01-12',12,16,'0-5'),
('Chihuahua','2026-01-13',20,25,'6-18'),
('Chiapas','2026-01-14',9,13,'19-40'),

('CDMX','2026-01-17',16,21,'19-40'),
('Jalisco','2026-01-18',22,27,'0-5'),
('Nuevo León','2026-01-19',14,18,'6-18'),
('Chihuahua','2026-01-20',25,28,'19-40'),
('Chiapas','2026-01-21',11,15,'0-5'),

('CDMX','2026-02-01',20,23,'0-5'),
('Jalisco','2026-02-02',28,30,'6-18'),
('Nuevo León','2026-02-03',18,21,'19-40'),
('Chihuahua','2026-02-04',35,38,'0-5'),
('Chiapas','2026-02-05',13,17,'6-18'),

('CDMX','2026-02-10',24,26,'6-18'),
('Jalisco','2026-02-11',32,34,'19-40'),
('Nuevo León','2026-02-12',20,24,'0-5'),
('Chihuahua','2026-02-13',40,42,'6-18'),
('Chiapas','2026-02-14',15,19,'19-40'),

('CDMX','2026-02-20',28,30,'19-40'),
('Jalisco','2026-02-21',36,39,'0-5'),
('Nuevo León','2026-02-22',23,27,'6-18'),
('Chihuahua','2026-02-23',45,48,'19-40'),
('Chiapas','2026-02-24',17,21,'0-5'),

('CDMX','2026-03-01',30,33,'0-5'),
('Jalisco','2026-03-02',40,43,'6-18'),
('Nuevo León','2026-03-03',25,29,'19-40'),
('Chihuahua','2026-03-04',50,53,'0-5'),
('Chiapas','2026-03-05',19,23,'6-18'),

('CDMX','2026-03-10',34,36,'6-18'),
('Jalisco','2026-03-11',45,47,'19-40'),
('Nuevo León','2026-03-12',28,31,'0-5'),
('Chihuahua','2026-03-13',55,58,'6-18'),
('Chiapas','2026-03-14',21,25,'19-40'),

('CDMX','2026-03-20',38,41,'19-40'),
('Jalisco','2026-03-21',48,50,'0-5'),
('Nuevo León','2026-03-22',30,33,'6-18'),
('Chihuahua','2026-03-23',60,63,'19-40'),
('Chiapas','2026-03-24',23,27,'0-5'),

('CDMX','2026-04-01',40,43,'0-5'),
('Jalisco','2026-04-02',52,55,'6-18'),
('Nuevo León','2026-04-03',32,36,'19-40'),
('Chihuahua','2026-04-04',65,68,'0-5'),
('Chiapas','2026-04-05',25,29,'6-18'),

('CDMX','2026-04-10',42,45,'6-18'),
('Jalisco','2026-04-11',55,58,'19-40'),
('Nuevo León','2026-04-12',35,38,'0-5'),
('Chihuahua','2026-04-13',70,74,'6-18'),
('Chiapas','2026-04-14',27,31,'19-40'),

('CDMX','2026-04-20',45,48,'19-40'),
('Jalisco','2026-04-21',58,61,'0-5'),
('Nuevo León','2026-04-22',38,42,'6-18'),
('Chihuahua','2026-04-23',75,79,'19-40'),
('Chiapas','2026-04-24',29,33,'0-5');

SELECT * FROM Measles_Cases;