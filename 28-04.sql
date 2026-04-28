CREATE DATABASE test;
USE test;

CREATE TABLE product (
	pro_id VARCHAR (25) PRIMARY KEY,
    pro_name VARCHAR (100) NOT NULL,
    brand VARCHAR (50),
    price DECIMAL (10,2) CHECK(price > 0),
    stock INT CHECK(stock > 0)
);

CREATE TABLE customer (
	customer_id VARCHAR (20) PRIMARY KEY,
    customer_name VARCHAR (100) NOT NULL,
    email VARCHAR (100),
    phone VARCHAR (15),
    address VARCHAR (200)
);

CREATE TABLE orders (
	order_id VARCHAR (20) PRIMARY KEY,
    order_date DATE,
    total DECIMAL (10,2),
    customer_id VARCHAR (20),
    FOREIGN KEY (customer_id) REFERENCES customer (customer_id) ON DELETE CASCADE
);

CREATE TABLE order_detail (
	order_id VARCHAR (20),
    pro_id VARCHAR (20),
    quantity INT,
    sale_price DECIMAL (10,2),
    PRIMARY KEY (order_id, pro_id),
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
	FOREIGN KEY (pro_id) REFERENCES product (pro_id)
);

ALTER TABLE orders
ADD note VARCHAR(100);

ALTER TABLE product
CHANGE brand Nha_San_Xuat VARCHAR(100);

DROP TABLE orders , order_detail;


INSERT INTO product 
VALUES ('P01', 'Macbook Air M2', 'Apple', 28000000, 10),
('P02', 'Iphone 15 Pro', 'Apple', 25000000, 15),
('P03', 'ASUS VIVOBOOK', 'ASUS', 15000000, 20),
('P04', 'Chuột logitech', 'Logitech', 25000000, 50),
('P05', 'SamsungA15', 'Samsung', 12000000, 8);

INSERT INTO customer
VALUES 
('C07', 'Nguyen Van Ab', 'onga@gmail.com', 0909097866, 'Hà Nội'),
('C02', 'Nguyen Van B', 'ongc@gmail.com', 0803599666, 'TPHCM'),
('C03', 'Tran Thi C', 'ccc@gmail.com', NULL, 'Đồng Nai'),
('C04', 'Nguyen Van D', 'ddn@gmail.com', NULL, 'Thanh Hóa'),
('C05', 'Nguyen Van E', 'egf@gmail.com', 090372266, 'TPHCM');

INSERT INTO orders 
VALUES 
('OR001', '2026-04-20', 28000000, 'C01'),
('OR002', '2026-04-20', 28000000, 'C02'),
('OR003', '2026-04-21', 50000000, 'C03'),
('OR004', '2026-04-22', 85000000, 'C04'),
('OR005', '2026-04-23', 40000000, 'C05');

INSERT INTO order_detail
VALUES 
('OR001', 'P01', 1, 28000000),
('OR002', 'P02', 1, 25000000),
('OR003', 'P03', 1, 250000),
('OR004', 'P04', 1, 15000000),
('OR005', 'P05', 1, 12000000);


SET SQL_SAFE_UPDATES = 0;

UPDATE product
SET price = price * 1.1
WHERE Nha_San_Xuat = 'Apple';

DELETE FROM customer
WHERE phone IS NULL;

SELECT *
FROM product 
WHERE price BETWEEN 10000000 AND 20000000;

SELECT *
FROM orders
WHERE order_id = 'OR001';

SELECT order_id, order_date
FROM orders
WHERE customer_id IN (
	SELECT customer_id
    FROM customer
    WHERE address = 'TPHCM'
);


