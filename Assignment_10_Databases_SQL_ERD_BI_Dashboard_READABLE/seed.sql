PRAGMA foreign_keys = ON;

INSERT INTO customer VALUES
(1,'Ava','Patel','ava.patel@example.com','555-0101'),
(2,'Noah','Smith','noah.smith@example.com','555-0102'),
(3,'Mia','Johnson','mia.johnson@example.com','555-0103'),
(4,'Liam','Garcia','liam.garcia@example.com','555-0104'),
(5,'Emma','Brown','emma.brown@example.com','555-0105'),
(6,'Ethan','Davis','ethan.davis@example.com','555-0106'),
(7,'Sophia','Wilson','sophia.wilson@example.com','555-0107'),
(8,'Lucas','Martinez','lucas.martinez@example.com','555-0108');

INSERT INTO device VALUES
(1,1,'Laptop','Dell','XPS 13','DXPS001'),
(2,2,'Phone','Apple','iPhone 14','IPH014A'),
(3,3,'Laptop','Lenovo','ThinkPad T14','LNT1401'),
(4,4,'Tablet','Samsung','Galaxy Tab S8','SGT0801'),
(5,5,'Phone','Google','Pixel 8','GPX0801'),
(6,6,'Laptop','Apple','MacBook Air M2','MBA2001'),
(7,7,'Phone','Samsung','Galaxy S23','SGS2301'),
(8,8,'Tablet','Apple','iPad Air','IPADA01'),
(9,1,'Phone','Apple','iPhone 12','IPH012B'),
(10,3,'Laptop','HP','EliteBook 840','HPE8401');

INSERT INTO technician VALUES
(1,'Jordan Lee','Laptop / PC',65),
(2,'Casey Morgan','Mobile Devices',60),
(3,'Taylor Brooks','Apple Devices',72),
(4,'Riley Chen','General Electronics',58);

INSERT INTO part VALUES
(1,'Laptop Battery',55,95),
(2,'Phone Screen',80,145),
(3,'USB-C Port',12,39),
(4,'Cooling Fan',22,55),
(5,'Tablet Digitizer',65,120),
(6,'SSD 1TB',58,110),
(7,'Charging Cable',8,20),
(8,'Keyboard Assembly',35,78);

INSERT INTO repair_order VALUES
(1,1,1,'2026-07-01','2026-07-04','Completed','Battery drains quickly',2.0),
(2,2,3,'2026-07-03','2026-07-05','Completed','Cracked screen',1.5),
(3,3,1,'2026-07-05','2026-07-10','Completed','Overheating',3.0),
(4,4,4,'2026-07-08','2026-07-12','Completed','Touch screen intermittent',2.5),
(5,5,2,'2026-07-10','2026-07-11','Completed','Charging port loose',1.0),
(6,6,3,'2026-07-12','2026-07-15','Completed','Keyboard keys not responding',2.0),
(7,7,2,'2026-07-15','2026-07-18','Completed','Cracked display',1.7),
(8,8,3,'2026-07-18','2026-07-21','Completed','Battery issue',1.4),
(9,9,2,'2026-07-21','2026-07-23','Completed','Charging problem',1.2),
(10,10,1,'2026-07-22','2026-07-29','Completed','Slow performance / storage upgrade',3.5),
(11,1,1,'2026-08-02',NULL,'In Progress','Fan noise returned',1.0),
(12,5,2,'2026-08-04',NULL,'Open','Intermittent power issue',0);

INSERT INTO repair_order_part VALUES
(1,1,1),
(2,2,1),
(3,4,1),
(4,5,1),
(5,3,1),
(6,8,1),
(7,2,1),
(8,1,1),
(9,7,1),
(10,6,1),
(11,4,1);

INSERT INTO invoice VALUES
(1,1,'2026-07-04',130,95,14.06,239.06,'Paid'),
(2,2,'2026-07-05',108,145,16.45,269.45,'Paid'),
(3,3,'2026-07-10',195,55,16.25,266.25,'Paid'),
(4,4,'2026-07-12',145,120,17.23,282.23,'Paid'),
(5,5,'2026-07-11',60,39,6.44,105.44,'Paid'),
(6,6,'2026-07-15',144,78,14.43,236.43,'Paid'),
(7,7,'2026-07-18',102,145,16.06,263.06,'Paid'),
(8,8,'2026-07-21',100.8,95,12.73,208.53,'Paid'),
(9,9,'2026-07-23',72,20,5.98,97.98,'Paid'),
(10,10,'2026-07-29',227.5,110,21.94,359.44,'Paid');
