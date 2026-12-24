-- RETAIL & E-COMMERCE BUSINESS ANALYTICS Project


DROP TABLE IF EXISTS returns, shipments, payments, order_items, orders, products, customers CASCADE;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(40) NOT NULL,
    last_name VARCHAR(40) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50),
    region VARCHAR(40),
    signup_date DATE,
    customer_segment VARCHAR(20)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_cost NUMERIC(10,2),
    list_price NUMERIC(10,2),
    active BOOLEAN
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    order_status VARCHAR(25),
    sales_channel VARCHAR(20),
    discount_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price NUMERIC(10,2)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_amount NUMERIC(10,2),
    payment_status VARCHAR(25)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    ship_date DATE,
    delivery_date DATE,
    shipping_city VARCHAR(50),
    shipping_fee NUMERIC(10,2),
    shipment_status VARCHAR(25)
);

CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_item_id INT REFERENCES order_items(order_item_id),
    return_date DATE,
    return_quantity INT,
    refund_amount NUMERIC(10,2),
    return_reason VARCHAR(50)
);

INSERT INTO customers VALUES
(1,'Aarav','Sharma','aarav@example.com','Kathmandu','Bagmati','2024-01-12','Regular'),
(2,'Sita','Thapa','sita@example.com','Pokhara','Gandaki','2024-02-05','Regular'),
(3,'Rohan','Adhikari','rohan@example.com','Lalitpur','Bagmati','2024-02-18','Premium'),
(4,'Maya','Gurung','maya@example.com','Chitwan','Bagmati','2024-03-01','Regular'),
(5,'Bibek','Karki','bibek@example.com','Biratnagar','Koshi','2024-03-15','New'),
(6,'Anisha','Rai','anisha@example.com','Dharan','Koshi','2024-04-02','Regular'),
(7,'Suman','KC','suman@example.com','Butwal','Lumbini','2024-04-19','Premium'),
(8,'Priya','Joshi','priya@example.com','Kathmandu','Bagmati','2024-05-10','Regular'),
(9,'Nabin','Shrestha','nabin@example.com','Bhaktapur','Bagmati','2024-05-21','New'),
(10,'Isha','Maharjan','isha@example.com','Lalitpur','Bagmati','2024-06-03','Regular'),
(11,'Kiran','Bhandari','kiran@example.com','Pokhara','Gandaki','2024-06-18','Premium'),
(12,'Riya','Poudel','riya@example.com','Hetauda','Bagmati','2024-07-07','Regular'),
(13,'Aayush','Basnet','aayush@example.com','Kathmandu','Bagmati','2024-07-22','New'),
(14,'Sabina','Lama','sabina@example.com','Janakpur','Madhesh','2024-08-11','Regular'),
(15,'Prakash','Shahi','prakash@example.com','Nepalgunj','Lumbini','2024-08-28','Regular'),
(16,'Nisha','Tamang','nisha@example.com','Dhulikhel','Bagmati','2024-09-09','New'),
(17,'Ramesh','Oli','ramesh@example.com','Dhangadhi','Sudurpashchim','2024-09-24','Regular'),
(18,'Alisha','Khadka','alisha@example.com','Kathmandu','Bagmati','2024-10-06','Premium'),
(19,'Dipesh','Ghimire','dipesh@example.com','Pokhara','Gandaki','2024-10-20','Regular'),
(20,'Manisha','Limbu','manisha@example.com','Itahari','Koshi','2024-11-02','New'),
(21,'Suraj','Malla',NULL,'Kathmandu','Bagmati','2024-11-17','Regular'),
(22,'Elina','Rana','elina@example.com',NULL,'Gandaki','2024-12-01','New');

INSERT INTO products VALUES
(101,'Wireless Mouse','Electronics',450,850,TRUE),
(102,'Mechanical Keyboard','Electronics',1800,2800,TRUE),
(103,'USB-C Hub','Electronics',1200,1900,TRUE),
(104,'Laptop Stand','Accessories',700,1200,TRUE),
(105,'Water Bottle','Lifestyle',250,500,TRUE),
(106,'Backpack','Lifestyle',1100,1800,TRUE),
(107,'Running Shoes','Fashion',2200,3500,TRUE),
(108,'Cotton T-Shirt','Fashion',400,750,TRUE),
(109,'Desk Lamp','Home',800,1350,TRUE),
(110,'Office Chair','Home',4500,6500,TRUE),
(111,'Notebook Set','Stationery',150,300,TRUE),
(112,'Old Model Earphones','Electronics',500,900,FALSE);

INSERT INTO orders VALUES
(1001,1,'2025-01-05','Delivered','Website',100),
(1002,2,'2025-01-08','Delivered','Mobile App',0),
(1003,3,'2025-01-12','Delivered','Website',250),
(1004,4,'2025-01-19','Cancelled','Website',0),
(1005,5,'2025-02-02','Delivered','Marketplace',100),
(1006,1,'2025-02-14','Delivered','Mobile App',0),
(1007,6,'2025-02-20','Shipped','Website',50),
(1008,7,'2025-03-03','Delivered','Website',200),
(1009,8,'2025-03-11','Delivered','Mobile App',0),
(1010,9,'2025-03-18','Processing','Marketplace',0),
(1011,10,'2025-04-01','Delivered','Website',150),
(1012,11,'2025-04-09','Delivered','Mobile App',100),
(1013,3,'2025-04-17','Delivered','Website',0),
(1014,12,'2025-04-25','Returned','Marketplace',100),
(1015,13,'2025-05-04','Delivered','Website',0),
(1016,14,'2025-05-13','Delivered','Mobile App',50),
(1017,15,'2025-05-21','Cancelled','Marketplace',0),
(1018,2,'2025-06-02','Delivered','Website',100),
(1019,16,'2025-06-10','Shipped','Mobile App',0),
(1020,17,'2025-06-18','Delivered','Website',200),
(1021,18,'2025-07-01','Delivered','Website',250),
(1022,19,'2025-07-09','Delivered','Marketplace',0),
(1023,20,'2025-07-17','Processing','Mobile App',50),
(1024,1,'2025-08-03','Delivered','Website',100),
(1025,7,'2025-08-12','Delivered','Mobile App',0),
(1026,8,'2025-08-20','Returned','Website',150),
(1027,11,'2025-09-02','Delivered','Marketplace',100),
(1028,21,'2025-09-11','Delivered','Website',0),
(1029,22,'2025-09-19','Cancelled','Mobile App',0),
(1030,3,'2025-10-04','Delivered','Website',300),
(1031,5,'2025-10-13','Delivered','Marketplace',100),
(1032,10,'2025-10-22','Shipped','Mobile App',0),
(1033,12,'2025-11-05','Delivered','Website',100),
(1034,14,'2025-11-14','Delivered','Website',0),
(1035,18,'2025-11-23','Processing','Mobile App',150),
(1036,19,'2025-12-02','Delivered','Marketplace',100),
(1037,6,'2025-12-10','Delivered','Website',0),
(1038,2,'2025-12-18','Delivered','Mobile App',50);

INSERT INTO order_items VALUES
(1,1001,101,2,850),(2,1001,105,1,500),
(3,1002,107,1,3500),(4,1002,108,2,750),
(5,1003,102,1,2800),(6,1003,103,1,1900),
(7,1004,110,1,6500),
(8,1005,106,1,1800),(9,1005,111,3,300),
(10,1006,101,1,850),(11,1006,104,1,1200),
(12,1007,109,2,1350),
(13,1008,107,1,3500),(14,1008,105,2,500),
(15,1009,102,1,2800),(16,1009,111,2,300),
(17,1010,103,1,1900),
(18,1011,110,1,6500),(19,1011,108,2,750),
(20,1012,106,2,1800),(21,1012,105,1,500),
(22,1013,102,1,2800),(23,1013,101,2,850),
(24,1014,107,1,3500),(25,1014,108,1,750),
(26,1015,104,2,1200),(27,1015,111,4,300),
(28,1016,109,1,1350),(29,1016,105,2,500),
(30,1017,110,1,6500),
(31,1018,107,1,3500),(32,1018,106,1,1800),
(33,1019,103,2,1900),
(34,1020,108,3,750),(35,1020,105,2,500),
(36,1021,110,1,6500),(37,1021,104,1,1200),
(38,1022,101,2,850),(39,1022,102,1,2800),
(40,1023,106,1,1800),
(41,1024,107,1,3500),(42,1024,105,1,500),
(43,1025,102,1,2800),(44,1025,103,1,1900),
(45,1026,108,2,750),(46,1026,111,2,300),
(47,1027,110,1,6500),
(48,1028,104,1,1200),(49,1028,101,1,850),
(50,1029,109,1,1350),
(51,1030,102,1,2800),(52,1030,103,2,1900),
(53,1031,106,1,1800),(54,1031,107,1,3500),
(55,1032,109,1,1350),
(56,1033,110,1,6500),(57,1033,111,2,300),
(58,1034,105,3,500),(59,1034,108,2,750),
(60,1035,103,1,1900),(61,1035,104,1,1200),
(62,1036,107,1,3500),(63,1036,106,1,1800),
(64,1037,101,3,850),(65,1037,111,2,300),
(66,1038,102,1,2800),(67,1038,105,2,500);

INSERT INTO payments VALUES
(1,1001,'2025-01-05','Card',2100,'Successful'),
(2,1002,'2025-01-08','Digital Wallet',5000,'Successful'),
(3,1003,'2025-01-12','Card',4450,'Successful'),
(4,1004,'2025-01-19','Cash on Delivery',6500,'Failed'),
(5,1005,'2025-02-02','Cash on Delivery',2600,'Successful'),
(6,1006,'2025-02-14','Digital Wallet',2050,'Successful'),
(7,1007,'2025-02-20','Card',2700,'Pending'),
(8,1008,'2025-03-03','Card',4300,'Successful'),
(9,1009,'2025-03-11','Digital Wallet',3400,'Successful'),
(10,1010,'2025-03-18','Cash on Delivery',1900,'Pending'),
(11,1011,'2025-04-01','Card',7850,'Successful'),
(12,1012,'2025-04-09','Digital Wallet',4000,'Successful'),
(13,1013,'2025-04-17','Card',4500,'Successful'),
(14,1014,'2025-04-25','Card',4150,'Refunded'),
(15,1015,'2025-05-04','Digital Wallet',3600,'Successful'),
(16,1016,'2025-05-13','Cash on Delivery',2300,'Successful'),
(17,1017,'2025-05-21','Card',6500,'Failed'),
(18,1018,'2025-06-02','Card',5200,'Successful'),
(19,1019,'2025-06-10','Digital Wallet',3800,'Pending'),
(20,1020,'2025-06-18','Card',4150,'Successful'),
(21,1021,'2025-07-01','Card',7450,'Successful'),
(22,1022,'2025-07-09','Cash on Delivery',4500,'Successful'),
(23,1023,'2025-07-17','Digital Wallet',1800,'Pending'),
(24,1024,'2025-08-03','Card',3900,'Successful'),
(25,1025,'2025-08-12','Digital Wallet',4700,'Successful'),
(26,1026,'2025-08-20','Card',1950,'Refunded'),
(27,1027,'2025-09-02','Card',6400,'Successful'),
(28,1028,'2025-09-11','Cash on Delivery',2050,'Successful'),
(29,1029,'2025-09-19','Digital Wallet',1350,'Failed'),
(30,1030,'2025-10-04','Card',6300,'Successful'),
(31,1031,'2025-10-13','Cash on Delivery',5200,'Successful'),
(32,1032,'2025-10-22','Digital Wallet',1350,'Pending'),
(33,1033,'2025-11-05','Card',6700,'Successful'),
(34,1034,'2025-11-14','Digital Wallet',2500,'Successful'),
(35,1035,'2025-11-23','Card',3100,'Pending'),
(36,1036,'2025-12-02','Cash on Delivery',5200,'Successful'),
(37,1037,'2025-12-10','Card',3150,'Successful'),
(38,1038,'2025-12-18','Digital Wallet',3750,'Successful');

INSERT INTO shipments VALUES
(1,1001,'2025-01-06','2025-01-09','Kathmandu',100,'Delivered'),
(2,1002,'2025-01-09','2025-01-13','Pokhara',150,'Delivered'),
(3,1003,'2025-01-13','2025-01-17','Lalitpur',100,'Delivered'),
(4,1005,'2025-02-03','2025-02-08','Biratnagar',200,'Delivered'),
(5,1006,'2025-02-15','2025-02-18','Kathmandu',100,'Delivered'),
(6,1007,'2025-02-21',NULL,'Dharan',200,'In Transit'),
(7,1008,'2025-03-04','2025-03-08','Butwal',200,'Delivered'),
(8,1009,'2025-03-12','2025-03-14','Kathmandu',100,'Delivered'),
(9,1010,NULL,NULL,'Bhaktapur',100,'Not Shipped'),
(10,1011,'2025-04-02','2025-04-06','Lalitpur',100,'Delivered'),
(11,1012,'2025-04-10','2025-04-15','Pokhara',150,'Delivered'),
(12,1013,'2025-04-18','2025-04-21','Lalitpur',100,'Delivered'),
(13,1014,'2025-04-26','2025-04-30','Hetauda',150,'Returned'),
(14,1015,'2025-05-05','2025-05-09','Kathmandu',100,'Delivered'),
(15,1016,'2025-05-14','2025-05-18','Janakpur',200,'Delivered'),
(16,1018,'2025-06-03','2025-06-07','Pokhara',150,'Delivered'),
(17,1019,'2025-06-11',NULL,'Dhulikhel',100,'In Transit'),
(18,1020,'2025-06-19','2025-06-22','Dhangadhi',250,'Delivered'),
(19,1021,'2025-07-02','2025-07-07','Kathmandu',100,'Delivered'),
(20,1022,'2025-07-10','2025-07-14','Pokhara',150,'Delivered'),
(21,1023,NULL,NULL,'Itahari',200,'Not Shipped'),
(22,1024,'2025-08-04','2025-08-08','Kathmandu',100,'Delivered'),
(23,1025,'2025-08-13','2025-08-16','Butwal',200,'Delivered'),
(24,1026,'2025-08-21','2025-08-25','Kathmandu',100,'Returned'),
(25,1027,'2025-09-03','2025-09-08','Pokhara',150,'Delivered'),
(26,1028,'2025-09-12','2025-09-15','Kathmandu',100,'Delivered'),
(27,1030,'2025-10-05','2025-10-10','Lalitpur',100,'Delivered'),
(28,1031,'2025-10-14','2025-10-19','Biratnagar',200,'Delivered'),
(29,1032,'2025-10-23',NULL,'Lalitpur',100,'In Transit'),
(30,1033,'2025-11-06','2025-11-10','Hetauda',150,'Delivered'),
(31,1034,'2025-11-15','2025-11-18','Janakpur',200,'Delivered'),
(32,1035,NULL,NULL,'Kathmandu',100,'Not Shipped'),
(33,1036,'2025-12-03','2025-12-07','Pokhara',150,'Delivered'),
(34,1037,'2025-12-11','2025-12-15','Dharan',200,'Delivered'),
(35,1038,'2025-12-19','2025-12-22','Pokhara',150,'Delivered');

INSERT INTO returns VALUES
(1,24,'2025-05-02',1,3500,'Wrong size'),
(2,45,'2025-08-27',1,750,'Damaged item'),
(3,46,'2025-08-27',1,300,'Damaged item'),
(4,4,'2025-01-16',1,750,'Changed mind'),
(5,58,'2025-11-21',1,500,'Wrong item');

-- Quick validation: expected row counts are 22, 12, 38, 67, 38, 35, 5.
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'shipments', COUNT(*) FROM shipments
UNION ALL SELECT 'returns', COUNT(*) FROM returns;
