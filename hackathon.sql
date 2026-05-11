CREATE DATABASE hackathon;
USE hackathon;

CREATE TABLE CREATOR (
	creator_id VARCHAR (5) PRIMARY KEY,
    creator_name VARCHAR (100),
    creator_email VARCHAR (100) UNIQUE,
    creator_phone VARCHAR(15) UNIQUE,
    creator_platform VARCHAR(50)
    
);

CREATE TABLE STUDIO (
	studio_id VARCHAR(5) PRIMARY KEY,
    studio_name VARCHAR (100),
    studio_lpcation VARCHAR (100),
    hourly_price DECIMAL(10,2),
    studio_status VARCHAR (20)
    
);

CREATE TABLE LiveSession (
	session_id INT AUTO_INCREMENT PRIMARY KEY,
    creator_id VARCHAR(5),
    studio_id VARCHAR(5),
    session_date DATE NULL,
    duration_hours INT,
    CONSTRAINT FOREIGN KEY (creator_id) references CREATOR(creator_id),
    CONSTRAINT FOREIGN KEY (studio_id) REFERENCES STUDIO(studio_id)
);

CREATE TABLE PAYMENT (
	payment_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT,
    payment_method VARCHAR(50),
    payment_amount DECIMAL (10,2),
    payment_date DATE,
    CONSTRAINT FOREIGN KEY (session_id) REFERENCES LiveSession(session_id)

);

INSERT INTO CREATOR 
VALUES
	('CR01','Nguyen Van A','a@live.com','0901111111','Tiktok'),
    ('CR02','Tran Thi B','b@live.com','0902222222','Youtube'),
    ('CR03','Le Minh C','c@live.com','0903333333','Facebook'),
    ('CR04','Pham Thi D','d@live.com','0904444444','Tiktok'),
    ('CR05','Vu Hoang E','e@live.com','0905555555','Shoppee live');
    
INSERT INTO STUDIO
VALUES
	('ST01','Studio A','Ha Noi','20.00','Available'),
    ('ST02','Studio B','HCM','25.00','Available'),
    ('ST03','Studio C','Danang','30.00','Booked'),
    ('ST04','Studio D','Ha Noi','22.00','Available'),
    ('ST05','Studio E','Can Tho','18.00','Maintenance');
    
INSERT INTO LiveSession (creator_id,studio_id, session_date,duration_hours)
VALUES 
('CR01','ST01','2025-05-01',3),
('CR02','ST02','2025-05-02',4),
('CR03','ST03','2025-05-03',2),
('CR04','ST04','2025-05-04',5),
('CR05','ST05','2025-05-05',1);

INSERT INTO PAYMENT (payment_method, payment_amount, payment_date)
VALUES
	('1','Cash',60.00,'2025-05-01'),
    ('2','Credit Card',100.00,'2025-05-02'),
    ('3','Bank Transter',60.00,'2025-05-03'),
    ('4','Credit Card',110.00,'2025-05-04'),
    ('5','Cash',25.00,'2025-05-05');
    
    
UPDATE CREATOR
SET creator_platform = 'Youtube'
WHERE creator_id = 'CR03' ;

UPDATE STUDIO
SET studio_status = 'Available'
WHERE studio_id = 'ST05';

UPDATE STUDIO
SET hourly_price = hourly_price * 0.9
WHERE studio_id = 'ST05';

SET SQL_SAFE_UPDATES = 0;

DELETE 
FROM PAYMENT
WHERE payment_method = 'Cash' and payment_date < '2025-05-03';

SELECT *
FROM STUDIO
WHERE studio_status = 'Available' and hourly_price > 20;

SELECT creator_name, creator_phone
FROM CREATOR
WHERE creator_platform = 'Tiktok';

SELECT studio_id, studio_name, hourly_price
FROM STUDIO
ORDER BY hourly_price DESC;

SELECT *
FROM PAYMENT 
WHERE payment_method = 'Credit Card'
limit 3;

SELECT creator_id, creator_name
FROM CREATOR
LIMIT 2
offset 2;