-- Scenario 1: Clinic Operations Analyst | Platform: DB Browser for SQLite
BEGIN TRANSACTION;

DROP TABLE IF EXISTS "visit_metrics";
DROP TABLE IF EXISTS "appointments";
DROP TABLE IF EXISTS "providers";
DROP TABLE IF EXISTS "patients";

CREATE TABLE patients (
	patient_id INTEGER PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	dob DATE NOT NULL,
	gender VARCHAR(30) NOT NULL
		CHECK (gender IN ('Woman', 'Man')),
	email VARCHAR (100)
);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (1,'Alicia','Bennett','1985-04-12','Woman','alicia.bennett@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (2,'Marcus','Williams','1978-09-23','Man','marcus.williams@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (3,'Denise','Campbell','1964-02-17','Woman','denise.campbell@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (4,'Andre','Thompson','1992-11-08','Man','andre.thompson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (5,'Sofia','Martinez','1990-06-30','Woman','sofia.martinez@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (6,'Daniel','Rivera','1981-01-14','Man','daniel.rivera@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (7,'Patricia','Johnson','1957-08-05','Woman','patricia.johnson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (8,'Michael','Brown','1969-12-19','Man','michael.brown@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (9,'Jasmine','Robinson','1997-03-21','Woman','jasmine.robinson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (10,'David','Anderson','1973-07-11','Man','david.anderson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (11,'Camila','Garcia','1988-10-02','Woman','camila.garcia@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (12,'Luis','Hernandez','1959-05-26','Man','luis.hernandez@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (13,'Michelle','Lewis','1976-04-09','Woman','michelle.lewis@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (14,'Kevin','Walker','1994-02-28','Man','kevin.walker@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (15,'Angela','Hall','1962-09-15','Woman','angela.hall@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (16,'Brian','Allen','1983-06-18','Man','brian.allen@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (17,'Nicole','Young','1999-01-07','Woman','nicole.young@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (18,'Anthony','King','1951-11-24','Man','anthony.king@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (19,'Monique','Wright','1986-08-13','Woman','monique.wright@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (20,'Christopher','Scott','1970-03-04','Man','christopher.scott@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (21,'Elena','Torres','1991-12-06','Woman','elena.torres@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (22,'Jose','Ramirez','1966-07-22','Man','jose.ramirez@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (23,'Sandra','Green','1955-10-16','Woman',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (24,'Eric','Adams','1989-05-03','Man','eric.adams@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (25,'Tanya','Baker','1979-02-10','Woman','tanya.baker@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (26,'Jason','Nelson','1996-09-27','Man','jason.nelson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (27,'Grace','Carter','1948-06-12','Woman','grace.carter@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (28,'Robert','Mitchell','1960-01-31','Man','robert.mitchell@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (29,'Brianna','Perez','2001-04-20','Woman','brianna.perez@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (30,'Steven','Roberts','1980-08-09','Man','steven.roberts@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (31,'Donna','Turner','1968-11-13','Woman','donna.turner@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (32,'Kenneth','Phillips','1953-03-29','Man',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (33,'Ashley','Parker','1993-07-05','Woman','ashley.parker@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (34,'Jonathan','Evans','1987-12-17','Man','jonathan.evans@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (35,'Marisol','Edwards','1974-05-21','Woman','marisol.edwards@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (36,'Patrick','Collins','1963-10-08','Man','patrick.collins@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (37,'Chloe','Stewart','2000-02-14','Woman','chloe.stewart@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (38,'Justin','Morris','1995-06-25','Man','justin.morris@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (39,'Deborah','Rogers','1958-09-01','Woman','deborah.rogers@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (40,'Raymond','Reed','1946-04-18','Man','raymond.reed@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (41,'Keisha','Cook','1982-11-30','Woman','keisha.cook@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (42,'Carlos','Morgan','1977-01-16','Man','carlos.morgan@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (43,'Natalie','Bell','1998-08-24','Woman','natalie.bell@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (44,'Aaron','Murphy','1990-03-12','Man','aaron.murphy@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (45,'Cynthia','Bailey','1961-07-28','Woman',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (46,'George','Cooper','1950-12-03','Man','george.cooper@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (47,'Vanessa','Richardson','1984-06-06','Woman','vanessa.richardson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (48,'Derrick','Cox','1972-02-22','Man','derrick.cox@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (49,'Isabella','Howard','2002-10-11','Woman','isabella.howard@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (50,'Samuel','Ward','1988-04-15','Man','samuel.ward@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (51,'Renee','Peterson','1967-08-19','Woman','renee.peterson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (52,'Victor','Gray','1956-01-09','Man','victor.gray@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (53,'Lauren','James','1991-05-07','Woman','lauren.james@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (54,'Nathan','Watson','1997-11-26','Man','nathan.watson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (55,'Teresa','Brooks','1975-03-18','Woman','teresa.brooks@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (56,'Edward','Kelly','1949-09-14','Man',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (57,'Aisha','Sanders','1986-12-01','Woman','aisha.sanders@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (58,'Brandon','Price','1993-06-23','Man','brandon.price@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (59,'Olivia','Bennett','2003-02-05','Woman','olivia.bennett@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (60,'Thomas','Wood','1965-10-27','Man','thomas.wood@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (61,'Yvette','Barnes','1971-04-03','Woman','yvette.barnes@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (62,'Isaiah','Ross','1999-07-16','Man','isaiah.ross@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (63,'Diana','Henderson','1954-11-10','Woman','diana.henderson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (64,'Adrian','Coleman','1985-01-25','Man','adrian.coleman@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (65,'Gabriela','Jenkins','1994-09-08','Woman','gabriela.jenkins@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (66,'Paul','Perry','1962-05-13','Man','paul.perry@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (67,'Sharon','Powell','1959-12-22','Woman',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (68,'Tyler','Long','2000-08-02','Man','tyler.long@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (69,'Erica','Patterson','1981-03-31','Woman','erica.patterson@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (70,'Vincent','Hughes','1976-06-17','Man','vincent.hughes@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (71,'Priya','Patel','1992-10-04','Woman','priya.patel@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (72,'Arjun','Shah','1987-02-20','Man','arjun.shah@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (73,'Mei','Chen','1969-08-26','Woman','mei.chen@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (74,'Daniel','Kim','1996-12-12','Man','daniel.kim@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (75,'Fatima','Hassan','1983-05-29','Woman','fatima.hassan@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (76,'Omar','Ali','1978-11-06','Man','omar.ali@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (77,'Rose','Pierre','1952-07-01','Woman','rose.pierre@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (78,'Jean','Joseph','1964-04-24','Man','jean.joseph@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (79,'Simone','Clarke','1989-09-19','Woman','simone.clarke@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (80,'Devon','Reid','1995-01-11','Man','devon.reid@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (81,'Audrey','Foster','1947-06-08','Woman',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (82,'Henry','Simmons','1957-10-30','Man','henry.simmons@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (83,'Danielle','Bryant','1980-02-16','Woman','danielle.bryant@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (84,'Malcolm','Alexander','1991-07-23','Man','malcolm.alexander@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (85,'Lucia','Flores','1973-12-09','Woman','lucia.flores@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (86,'Miguel','Gonzalez','1968-05-04','Man','miguel.gonzalez@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (87,'Stephanie','Washington','1988-03-15','Woman','stephanie.washington@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (88,'Darius','Butler','1998-09-28','Man','darius.butler@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (89,'Evelyn','Russell','1960-11-02','Woman','evelyn.russell@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (90,'Frank','Griffin','1951-02-07','Man',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (91,'Maya','Diaz','2004-06-14','Woman','maya.diaz@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (92,'Noah','Hayes','2002-01-20','Man','noah.hayes@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (93,'Jacqueline','Myers','1970-08-11','Woman','jacqueline.myers@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (94,'Wesley','Ford','1984-12-28','Man','wesley.ford@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (95,'Nadia','Hamilton','1990-04-26','Woman','nadia.hamilton@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (96,'Peter','Graham','1966-06-03','Man','peter.graham@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (97,'Caroline','Sullivan','1979-10-21','Woman','caroline.sullivan@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (98,'Ethan','Wallace','1994-03-09','Man','ethan.wallace@example.com');
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (99,'Marsha','Grant','1955-01-18','Woman',NULL);
INSERT INTO "patients" ("patient_id","first_name","last_name","dob","gender","email") VALUES (100,'Julian','West','1982-07-30','Man','julian.west@example.com');

CREATE TABLE providers (
	provider_id INTEGER PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	specialty VARCHAR(50) NOT NULL
);
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (1,'Andrea','Morgan','Family Medicine');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (2,'David','Chen','Family Medicine');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (3,'Patricia','Reynolds','Family Medicine');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (4,'Michael','Baptiste','Cardiology');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (5,'Anita','Shah','Cardiology');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (6,'Carlos','Mendez','Cardiology');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (7,'Rachel','Brooks','Dermatology');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (8,'Daniel','Park','Dermatology');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (9,'Simone','Ellis','Dermatology');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (10,'James','Wilson','Orthopedics');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (11,'Elena','Vargas','Orthopedics');
INSERT INTO "providers" ("provider_id","first_name","last_name","specialty") VALUES (12,'Marcus','Cole','Orthopedics');

CREATE TABLE appointments (
	appointment_id INTEGER PRIMARY KEY,
	patient_id INTEGER NOT NULL,
	provider_id INTEGER NOT NULL,
	appointment_date DATETIME NOT NULL,
	status VARCHAR(20) NOT NULL
		CHECK (status IN ('Completed', 'Canceled', 'No-Show')),
	FOREIGN KEY (patient_id)
		REFERENCES patients(patient_id),
	FOREIGN KEY (provider_id)
		REFERENCES providers(provider_id)
);
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (1,1,1,'2025-03-01 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (2,2,2,'2025-03-03 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (3,3,3,'2025-03-05 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (4,4,4,'2025-03-07 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (5,5,5,'2025-03-09 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (6,6,6,'2025-03-11 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (7,7,7,'2025-03-13 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (8,8,8,'2025-03-15 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (9,9,9,'2025-03-17 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (10,10,10,'2025-03-19 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (11,11,11,'2025-03-21 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (12,12,12,'2025-04-01 11:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (13,13,1,'2025-04-03 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (14,14,2,'2025-04-05 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (15,15,3,'2025-04-07 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (16,16,4,'2025-04-09 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (17,17,5,'2025-04-11 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (18,18,6,'2025-04-13 08:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (19,19,7,'2025-04-15 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (20,20,8,'2025-04-17 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (21,21,9,'2025-04-19 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (22,22,10,'2025-04-21 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (23,23,11,'2025-05-01 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (24,24,12,'2025-05-03 14:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (25,25,1,'2025-05-05 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (26,26,2,'2025-05-07 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (27,27,3,'2025-05-09 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (28,28,4,'2025-05-11 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (29,29,5,'2025-05-13 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (30,30,6,'2025-05-15 11:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (31,31,7,'2025-05-17 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (32,32,8,'2025-05-19 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (33,33,9,'2025-05-21 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (34,34,10,'2025-06-01 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (35,35,11,'2025-06-03 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (36,36,12,'2025-06-05 08:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (37,37,1,'2025-06-07 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (38,38,2,'2025-06-09 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (39,39,3,'2025-06-11 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (40,40,4,'2025-06-13 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (41,41,5,'2025-06-15 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (42,42,6,'2025-06-17 14:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (43,43,7,'2025-06-19 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (44,44,8,'2025-06-21 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (45,45,9,'2025-07-01 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (46,46,10,'2025-07-03 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (47,47,11,'2025-07-05 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (48,48,12,'2025-07-07 11:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (49,49,1,'2025-07-09 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (50,50,2,'2025-07-11 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (51,51,3,'2025-07-13 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (52,52,4,'2025-07-15 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (53,53,5,'2025-07-17 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (54,54,6,'2025-07-19 08:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (55,55,7,'2025-07-21 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (56,56,8,'2025-08-01 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (57,57,9,'2025-08-03 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (58,58,10,'2025-08-05 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (59,59,11,'2025-08-07 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (60,60,12,'2025-08-09 14:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (61,61,1,'2025-08-11 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (62,62,2,'2025-08-13 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (63,63,3,'2025-08-15 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (64,64,4,'2025-08-17 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (65,65,5,'2025-08-19 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (66,66,6,'2025-08-21 11:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (67,67,7,'2025-09-01 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (68,68,8,'2025-09-03 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (69,69,9,'2025-09-05 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (70,70,10,'2025-09-07 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (71,71,11,'2025-09-09 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (72,72,12,'2025-09-11 08:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (73,73,1,'2025-09-13 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (74,74,2,'2025-09-15 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (75,75,3,'2025-09-17 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (76,76,4,'2025-09-19 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (77,77,5,'2025-09-21 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (78,78,6,'2025-10-01 14:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (79,79,7,'2025-10-03 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (80,80,8,'2025-10-05 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (81,81,9,'2025-10-07 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (82,82,10,'2025-10-09 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (83,83,11,'2025-10-11 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (84,84,12,'2025-10-13 11:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (85,85,1,'2025-10-15 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (86,86,2,'2025-10-17 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (87,87,3,'2025-10-19 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (88,88,4,'2025-10-21 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (89,89,5,'2025-11-01 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (90,90,6,'2025-11-03 08:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (91,91,7,'2025-11-05 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (92,92,8,'2025-11-07 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (93,93,9,'2025-11-09 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (94,94,10,'2025-11-11 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (95,95,11,'2025-11-13 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (96,96,12,'2025-11-15 14:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (97,97,1,'2025-11-17 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (98,98,2,'2025-11-19 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (99,99,3,'2025-11-21 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (100,100,4,'2025-12-01 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (101,9,5,'2025-12-03 13:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (102,10,6,'2025-12-05 11:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (103,11,7,'2025-12-07 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (104,12,8,'2025-12-09 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (105,13,9,'2025-12-11 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (106,14,10,'2025-12-13 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (107,15,11,'2025-12-15 10:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (108,16,12,'2025-12-17 08:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (109,17,1,'2025-12-19 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (110,18,2,'2025-12-21 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (111,19,3,'2026-01-01 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (112,20,4,'2026-01-03 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (113,21,5,'2026-01-05 16:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (114,22,6,'2026-01-07 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (115,23,7,'2026-01-09 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (116,24,8,'2026-01-11 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (117,25,9,'2026-01-13 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (118,26,10,'2026-01-15 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (119,27,11,'2026-01-17 13:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (120,28,12,'2026-01-19 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (121,29,1,'2026-01-21 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (122,30,2,'2026-02-01 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (123,31,3,'2026-02-03 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (124,32,4,'2026-02-05 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (125,33,5,'2026-02-07 10:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (126,34,6,'2026-02-09 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (127,35,7,'2026-02-11 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (128,36,8,'2026-02-13 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (129,37,9,'2026-02-15 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (130,38,10,'2026-02-17 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (131,39,11,'2026-02-19 16:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (132,40,12,'2026-02-21 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (133,41,1,'2026-03-01 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (134,42,2,'2026-03-03 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (135,43,3,'2026-03-05 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (136,44,4,'2026-03-07 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (137,45,5,'2026-03-09 13:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (138,46,6,'2026-03-11 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (139,47,7,'2026-03-13 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (140,48,8,'2026-03-15 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (141,49,9,'2026-03-17 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (142,50,10,'2026-03-19 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (143,51,11,'2026-03-21 10:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (144,52,12,'2026-04-01 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (145,53,1,'2026-04-03 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (146,54,2,'2026-04-05 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (147,55,3,'2026-04-07 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (148,56,4,'2026-04-09 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (149,57,5,'2026-04-11 16:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (150,58,6,'2026-04-13 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (151,59,7,'2026-04-15 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (152,60,8,'2026-04-17 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (153,61,9,'2026-04-19 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (154,62,10,'2026-04-21 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (155,63,11,'2026-05-01 13:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (156,64,12,'2026-05-03 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (157,65,1,'2026-05-05 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (158,66,2,'2026-05-07 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (159,67,3,'2026-05-09 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (160,68,4,'2026-05-11 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (161,69,5,'2026-05-13 10:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (162,70,6,'2026-05-15 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (163,71,7,'2026-05-17 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (164,72,8,'2026-05-19 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (165,73,9,'2026-05-21 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (166,74,10,'2026-06-01 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (167,75,11,'2026-06-03 16:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (168,76,12,'2026-06-05 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (169,77,1,'2026-06-07 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (170,78,2,'2026-06-09 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (171,79,3,'2026-06-11 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (172,80,4,'2026-06-13 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (173,81,5,'2026-06-15 13:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (174,82,6,'2026-06-17 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (175,83,7,'2026-06-19 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (176,84,8,'2026-06-21 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (177,85,9,'2026-07-01 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (178,86,10,'2026-07-03 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (179,87,11,'2026-07-05 10:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (180,88,12,'2026-07-07 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (181,89,1,'2026-07-09 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (182,90,2,'2026-07-11 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (183,91,3,'2026-07-13 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (184,92,4,'2026-07-15 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (185,93,5,'2026-07-17 16:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (186,94,6,'2026-07-19 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (187,95,7,'2026-07-21 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (188,96,8,'2026-08-01 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (189,97,9,'2026-08-03 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (190,98,10,'2026-08-05 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (191,99,11,'2026-08-07 13:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (192,100,12,'2026-08-09 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (193,9,1,'2026-08-11 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (194,10,2,'2026-08-13 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (195,11,3,'2026-08-15 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (196,12,4,'2026-08-17 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (197,13,5,'2026-08-19 10:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (198,14,6,'2026-08-21 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (199,15,7,'2026-09-01 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (200,16,8,'2026-09-03 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (201,17,9,'2026-09-05 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (202,18,10,'2026-09-07 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (203,19,11,'2026-09-09 16:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (204,20,12,'2026-09-11 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (205,21,1,'2026-09-13 12:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (206,22,2,'2026-09-15 10:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (207,23,3,'2026-09-17 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (208,24,4,'2026-09-19 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (209,25,5,'2026-09-21 13:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (210,26,6,'2026-10-01 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (211,27,7,'2026-10-03 09:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (212,28,8,'2026-10-05 16:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (213,29,9,'2026-10-07 14:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (214,30,10,'2026-10-09 12:00','No-Show');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (215,31,11,'2026-10-11 10:00','Canceled');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (216,32,12,'2026-10-13 08:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (217,33,1,'2026-10-15 15:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (218,34,2,'2026-10-17 13:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (219,35,3,'2026-10-19 11:00','Completed');
INSERT INTO "appointments" ("appointment_id","patient_id","provider_id","appointment_date","status") VALUES (220,36,4,'2026-10-21 09:00','No-Show');

CREATE TABLE visit_metrics (
	appointment_id INTEGER PRIMARY KEY,
	check_in_time DATETIME NOT NULL,
	seen_by_provider_time DATETIME NOT NULL,
	check_out_time DATETIME NOT NULL,
	FOREIGN KEY (appointment_id)
		REFERENCES appointments(appointment_id),
	CHECK (seen_by_provider_time >= check_in_time),
	CHECK (check_out_time >= seen_by_provider_time)
);
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (1,'2025-03-01 14:50','2025-03-01 15:01','2025-03-01 15:22');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (2,'2025-03-03 12:50','2025-03-03 13:02','2025-03-03 13:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (3,'2025-03-05 10:50','2025-03-05 11:03','2025-03-05 11:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (4,'2025-03-07 08:50','2025-03-07 09:14','2025-03-07 09:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (5,'2025-03-09 15:50','2025-03-09 16:15','2025-03-09 16:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (6,'2025-03-11 13:50','2025-03-11 14:16','2025-03-11 14:42');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (7,'2025-03-13 11:50','2025-03-13 12:05','2025-03-13 12:32');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (8,'2025-03-15 09:50','2025-03-15 10:06','2025-03-15 10:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (9,'2025-03-17 07:50','2025-03-17 08:07','2025-03-17 08:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (10,'2025-03-19 14:50','2025-03-19 15:15','2025-03-19 15:45');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (11,'2025-03-21 12:50','2025-03-21 13:16','2025-03-21 13:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (13,'2025-04-03 08:50','2025-04-03 09:00','2025-04-03 09:22');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (14,'2025-04-05 15:50','2025-04-05 16:01','2025-04-05 16:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (15,'2025-04-07 13:50','2025-04-07 14:02','2025-04-07 14:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (16,'2025-04-09 11:50','2025-04-09 12:13','2025-04-09 12:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (17,'2025-04-11 09:50','2025-04-11 10:14','2025-04-11 10:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (19,'2025-04-15 14:50','2025-04-15 15:04','2025-04-15 15:32');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (20,'2025-04-17 12:50','2025-04-17 13:05','2025-04-17 13:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (21,'2025-04-19 10:50','2025-04-19 11:06','2025-04-19 11:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (22,'2025-04-21 08:50','2025-04-21 09:14','2025-04-21 09:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (23,'2025-05-01 15:50','2025-05-01 16:15','2025-05-01 16:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (25,'2025-05-05 11:50','2025-05-05 12:12','2025-05-05 12:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (26,'2025-05-07 09:50','2025-05-07 10:00','2025-05-07 10:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (27,'2025-05-09 07:50','2025-05-09 08:01','2025-05-09 08:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (28,'2025-05-11 14:50','2025-05-11 15:12','2025-05-11 15:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (29,'2025-05-13 12:50','2025-05-13 13:13','2025-05-13 13:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (31,'2025-05-17 08:50','2025-05-17 09:03','2025-05-17 09:32');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (32,'2025-05-19 15:50','2025-05-19 16:04','2025-05-19 16:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (33,'2025-05-21 13:50','2025-05-21 14:05','2025-05-21 14:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (34,'2025-06-01 11:50','2025-06-01 12:13','2025-06-01 12:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (35,'2025-06-03 09:50','2025-06-03 10:14','2025-06-03 10:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (37,'2025-06-07 14:50','2025-06-07 15:11','2025-06-07 15:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (38,'2025-06-09 12:50','2025-06-09 13:12','2025-06-09 13:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (39,'2025-06-11 10:50','2025-06-11 11:00','2025-06-11 11:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (40,'2025-06-13 08:50','2025-06-13 09:11','2025-06-13 09:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (41,'2025-06-15 15:50','2025-06-15 16:12','2025-06-15 16:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (43,'2025-06-19 11:50','2025-06-19 12:02','2025-06-19 12:32');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (44,'2025-06-21 09:50','2025-06-21 10:03','2025-06-21 10:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (45,'2025-07-01 07:50','2025-07-01 08:04','2025-07-01 08:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (46,'2025-07-03 14:50','2025-07-03 15:12','2025-07-03 15:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (47,'2025-07-05 12:50','2025-07-05 13:13','2025-07-05 13:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (49,'2025-07-09 08:50','2025-07-09 09:10','2025-07-09 09:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (50,'2025-07-11 15:50','2025-07-11 16:11','2025-07-11 16:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (51,'2025-07-13 13:50','2025-07-13 14:12','2025-07-13 14:39');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (52,'2025-07-15 11:50','2025-07-15 12:10','2025-07-15 12:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (53,'2025-07-17 09:50','2025-07-17 10:11','2025-07-17 10:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (55,'2025-07-21 14:50','2025-07-21 15:01','2025-07-21 15:21');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (56,'2025-08-01 12:50','2025-08-01 13:02','2025-08-01 13:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (57,'2025-08-03 10:50','2025-08-03 11:03','2025-08-03 11:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (58,'2025-08-05 08:50','2025-08-05 09:11','2025-08-05 09:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (59,'2025-08-07 15:50','2025-08-07 16:12','2025-08-07 16:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (61,'2025-08-11 11:50','2025-08-11 12:09','2025-08-11 12:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (62,'2025-08-13 09:50','2025-08-13 10:10','2025-08-13 10:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (63,'2025-08-15 07:50','2025-08-15 08:11','2025-08-15 08:39');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (64,'2025-08-17 14:50','2025-08-17 15:22','2025-08-17 15:51');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (65,'2025-08-19 12:50','2025-08-19 13:10','2025-08-19 13:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (67,'2025-09-01 08:50','2025-09-01 09:00','2025-09-01 09:21');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (68,'2025-09-03 15:50','2025-09-03 16:01','2025-09-03 16:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (69,'2025-09-05 13:50','2025-09-05 14:02','2025-09-05 14:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (70,'2025-09-07 11:50','2025-09-07 12:10','2025-09-07 12:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (71,'2025-09-09 09:50','2025-09-09 10:11','2025-09-09 10:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (73,'2025-09-13 14:50','2025-09-13 15:08','2025-09-13 15:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (74,'2025-09-15 12:50','2025-09-15 13:09','2025-09-15 13:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (75,'2025-09-17 10:50','2025-09-17 11:10','2025-09-17 11:39');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (76,'2025-09-19 08:50','2025-09-19 09:21','2025-09-19 09:51');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (77,'2025-09-21 15:50','2025-09-21 16:22','2025-09-21 16:42');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (79,'2025-10-03 11:50','2025-10-03 11:59','2025-10-03 12:21');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (80,'2025-10-05 09:50','2025-10-05 10:00','2025-10-05 10:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (81,'2025-10-07 07:50','2025-10-07 08:01','2025-10-07 08:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (82,'2025-10-09 14:50','2025-10-09 15:09','2025-10-09 15:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (83,'2025-10-11 12:50','2025-10-11 13:10','2025-10-11 13:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (85,'2025-10-15 08:50','2025-10-15 09:07','2025-10-15 09:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (86,'2025-10-17 15:50','2025-10-17 16:08','2025-10-17 16:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (87,'2025-10-19 13:50','2025-10-19 14:09','2025-10-19 14:39');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (88,'2025-10-21 11:50','2025-10-21 12:20','2025-10-21 12:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (89,'2025-11-01 09:50','2025-11-01 10:21','2025-11-01 10:42');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (91,'2025-11-05 14:50','2025-11-05 14:58','2025-11-05 15:21');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (92,'2025-11-07 12:50','2025-11-07 12:59','2025-11-07 13:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (93,'2025-11-09 10:50','2025-11-09 11:00','2025-11-09 11:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (94,'2025-11-11 08:50','2025-11-11 09:08','2025-11-11 09:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (95,'2025-11-13 15:50','2025-11-13 16:09','2025-11-13 16:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (97,'2025-11-17 11:50','2025-11-17 12:06','2025-11-17 12:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (98,'2025-11-19 09:50','2025-11-19 10:07','2025-11-19 10:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (99,'2025-11-21 07:50','2025-11-21 08:08','2025-11-21 08:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (100,'2025-12-01 14:50','2025-12-01 15:19','2025-12-01 15:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (103,'2025-12-07 08:50','2025-12-07 09:10','2025-12-07 09:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (104,'2025-12-09 15:50','2025-12-09 15:58','2025-12-09 16:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (105,'2025-12-11 13:50','2025-12-11 13:59','2025-12-11 14:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (106,'2025-12-13 11:50','2025-12-13 12:07','2025-12-13 12:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (109,'2025-12-19 14:50','2025-12-19 15:05','2025-12-19 15:35');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (110,'2025-12-21 12:50','2025-12-21 13:06','2025-12-21 13:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (111,'2026-01-01 10:50','2026-01-01 11:07','2026-01-01 11:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (112,'2026-01-03 08:50','2026-01-03 09:18','2026-01-03 09:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (114,'2026-01-07 13:50','2026-01-07 14:20','2026-01-07 14:44');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (115,'2026-01-09 11:50','2026-01-09 12:09','2026-01-09 12:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (116,'2026-01-11 09:50','2026-01-11 10:10','2026-01-11 10:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (117,'2026-01-13 07:50','2026-01-13 07:58','2026-01-13 08:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (118,'2026-01-15 14:50','2026-01-15 15:06','2026-01-15 15:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (120,'2026-01-19 10:50','2026-01-19 11:08','2026-01-19 11:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (121,'2026-01-21 08:50','2026-01-21 09:04','2026-01-21 09:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (122,'2026-02-01 15:50','2026-02-01 16:05','2026-02-01 16:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (123,'2026-02-03 13:50','2026-02-03 14:06','2026-02-03 14:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (124,'2026-02-05 11:50','2026-02-05 12:17','2026-02-05 12:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (126,'2026-02-09 07:50','2026-02-09 08:19','2026-02-09 08:44');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (127,'2026-02-11 14:50','2026-02-11 15:08','2026-02-11 15:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (128,'2026-02-13 12:50','2026-02-13 13:09','2026-02-13 13:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (129,'2026-02-15 10:50','2026-02-15 11:10','2026-02-15 11:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (130,'2026-02-17 08:50','2026-02-17 09:05','2026-02-17 09:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (132,'2026-02-21 13:50','2026-02-21 14:07','2026-02-21 14:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (133,'2026-03-01 11:50','2026-03-01 12:03','2026-03-01 12:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (134,'2026-03-03 09:50','2026-03-03 10:04','2026-03-03 10:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (135,'2026-03-05 07:50','2026-03-05 08:05','2026-03-05 08:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (136,'2026-03-07 14:50','2026-03-07 15:16','2026-03-07 15:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (138,'2026-03-11 10:50','2026-03-11 11:18','2026-03-11 11:44');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (139,'2026-03-13 08:50','2026-03-13 09:07','2026-03-13 09:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (140,'2026-03-15 15:50','2026-03-15 16:08','2026-03-15 16:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (141,'2026-03-17 13:50','2026-03-17 14:09','2026-03-17 14:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (142,'2026-03-19 11:50','2026-03-19 12:17','2026-03-19 12:47');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (144,'2026-04-01 07:50','2026-04-01 08:06','2026-04-01 08:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (145,'2026-04-03 14:50','2026-04-03 15:02','2026-04-03 15:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (146,'2026-04-05 12:50','2026-04-05 13:03','2026-04-05 13:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (147,'2026-04-07 10:50','2026-04-07 11:04','2026-04-07 11:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (148,'2026-04-09 08:50','2026-04-09 09:15','2026-04-09 09:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (150,'2026-04-13 13:50','2026-04-13 14:17','2026-04-13 14:44');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (151,'2026-04-15 11:50','2026-04-15 12:06','2026-04-15 12:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (152,'2026-04-17 09:50','2026-04-17 10:07','2026-04-17 10:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (153,'2026-04-19 07:50','2026-04-19 08:08','2026-04-19 08:38');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (154,'2026-04-21 14:50','2026-04-21 15:16','2026-04-21 15:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (156,'2026-05-03 10:50','2026-05-03 11:05','2026-05-03 11:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (157,'2026-05-05 08:50','2026-05-05 09:01','2026-05-05 09:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (158,'2026-05-07 15:50','2026-05-07 16:02','2026-05-07 16:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (159,'2026-05-09 13:50','2026-05-09 14:03','2026-05-09 14:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (160,'2026-05-11 11:50','2026-05-11 12:14','2026-05-11 12:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (162,'2026-05-15 07:50','2026-05-15 08:16','2026-05-15 08:44');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (163,'2026-05-17 14:50','2026-05-17 15:05','2026-05-17 15:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (164,'2026-05-19 12:50','2026-05-19 13:06','2026-05-19 13:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (165,'2026-05-21 10:50','2026-05-21 11:07','2026-05-21 11:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (166,'2026-06-01 08:50','2026-06-01 09:15','2026-06-01 09:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (168,'2026-06-05 13:50','2026-06-05 14:17','2026-06-05 14:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (169,'2026-06-07 11:50','2026-06-07 12:00','2026-06-07 12:24');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (170,'2026-06-09 09:50','2026-06-09 10:01','2026-06-09 10:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (171,'2026-06-11 07:50','2026-06-11 08:02','2026-06-11 08:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (172,'2026-06-13 14:50','2026-06-13 15:13','2026-06-13 15:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (174,'2026-06-17 10:50','2026-06-17 11:15','2026-06-17 11:44');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (175,'2026-06-19 08:50','2026-06-19 09:04','2026-06-19 09:34');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (176,'2026-06-21 15:50','2026-06-21 16:05','2026-06-21 16:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (177,'2026-07-01 13:50','2026-07-01 14:06','2026-07-01 14:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (178,'2026-07-03 11:50','2026-07-03 12:14','2026-07-03 12:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (180,'2026-07-07 07:50','2026-07-07 08:16','2026-07-07 08:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (181,'2026-07-09 14:50','2026-07-09 15:12','2026-07-09 15:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (182,'2026-07-11 12:50','2026-07-11 13:00','2026-07-11 13:26');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (183,'2026-07-13 10:50','2026-07-13 11:01','2026-07-13 11:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (184,'2026-07-15 08:50','2026-07-15 09:12','2026-07-15 09:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (186,'2026-07-19 13:50','2026-07-19 14:14','2026-07-19 14:44');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (187,'2026-07-21 11:50','2026-07-21 12:03','2026-07-21 12:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (188,'2026-08-01 09:50','2026-08-01 10:04','2026-08-01 10:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (189,'2026-08-03 07:50','2026-08-03 08:05','2026-08-03 08:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (190,'2026-08-05 14:50','2026-08-05 15:13','2026-08-05 15:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (192,'2026-08-09 10:50','2026-08-09 11:15','2026-08-09 11:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (193,'2026-08-11 08:50','2026-08-11 09:11','2026-08-11 09:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (194,'2026-08-13 15:50','2026-08-13 16:12','2026-08-13 16:39');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (195,'2026-08-15 13:50','2026-08-15 14:00','2026-08-15 14:28');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (196,'2026-08-17 11:50','2026-08-17 12:11','2026-08-17 12:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (198,'2026-08-21 07:50','2026-08-21 08:13','2026-08-21 08:33');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (199,'2026-09-01 14:50','2026-09-01 15:02','2026-09-01 15:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (200,'2026-09-03 12:50','2026-09-03 13:03','2026-09-03 13:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (201,'2026-09-05 10:50','2026-09-05 11:04','2026-09-05 11:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (202,'2026-09-07 08:50','2026-09-07 09:12','2026-09-07 09:36');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (204,'2026-09-11 13:50','2026-09-11 14:14','2026-09-11 14:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (205,'2026-09-13 11:50','2026-09-13 12:10','2026-09-13 12:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (206,'2026-09-15 09:50','2026-09-15 10:11','2026-09-15 10:39');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (207,'2026-09-17 07:50','2026-09-17 08:12','2026-09-17 08:41');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (208,'2026-09-19 14:50','2026-09-19 15:10','2026-09-19 15:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (210,'2026-10-01 10:50','2026-10-01 11:12','2026-10-01 11:33');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (211,'2026-10-03 08:50','2026-10-03 09:01','2026-10-03 09:23');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (212,'2026-10-05 15:50','2026-10-05 16:02','2026-10-05 16:25');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (213,'2026-10-07 13:50','2026-10-07 14:03','2026-10-07 14:27');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (216,'2026-10-13 07:50','2026-10-13 08:13','2026-10-13 08:40');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (217,'2026-10-15 14:50','2026-10-15 15:09','2026-10-15 15:37');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (218,'2026-10-17 12:50','2026-10-17 13:10','2026-10-17 13:39');
INSERT INTO "visit_metrics" ("appointment_id","check_in_time","seen_by_provider_time","check_out_time") VALUES (219,'2026-10-19 10:50','2026-10-19 11:11','2026-10-19 11:41');
COMMIT;

-- AI-use note:
-- Patients: I asked ChatGPT to “Generate 100 realistic mock patients
-- to start. with column names.” I used the generated IDs, names,
-- dates of birth, gender values, and email addresses.
--
-- Providers: ChatGPT generated 12 mock providers across four specialties. I checked
-- the counts and corrected an inconsistent Family Medicine entry.
--
-- Appointments: I asked for dates from March 1, 2025, to October 31, 2026,
-- with about 82% completed, 10% no-show, and 8% canceled. I also asked
-- for some patients whose last completed appointment was over a year ago.
-- ChatGPT generated 220 appointments using the existing patient and provider IDs.
--
-- Visit metrics: ChatGPT helped generate check-in, seen-by-provider,
-- and check-out times for completed appointments.
--
-- I tested the export in an empty database and confirmed it rebuilt
-- all four tables with 513 total rows and no foreign key violations.