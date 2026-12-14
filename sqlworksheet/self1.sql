create database sales_managementdb;

use sales_managementdb;

create table productlines(
productLine varchar(40) primary key,
textDescription varchar(100)
);


create table products(
productCode varchar(20)  primary key,
productName varchar(100),
productLine varchar(40),
productScale varchar(10),
buyPrice int,
msrp int,
foreign key (productline) references productlines(productline));

CREATE TABLE customers(
    customerNumber INT AUTO_INCREMENT PRIMARY KEY,
    customerName VARCHAR(50),
    contactLastName VARCHAR(50),
    city VARCHAR(40),
    country VARCHAR(30)
);

CREATE TABLE orderdetails(
    orderNumber INT AUTO_INCREMENT PRIMARY KEY,
    orderDate DATE,
    requiredDate DATE,
    shippedDate DATE,
    progress VARCHAR(30)
   
);

CREATE TABLE payment(
   
    checkNumber VARCHAR(30),
    paymentDate DATE,
    amount INT
);



INSERT INTO productlines
(productLine, textDescription)
VALUES
('Classic Cars', 'Classic and vintage cars'),
('Motorcycles', 'Sports and touring motorcycles'),
('Planes', 'Commercial and private planes'),
('Ships', 'Model ships and boats'),
('Trucks and Buses', 'Trucks and buses'),
('Vintage Cars', 'Vintage automobile models');

INSERT INTO products
(productCode, productName, productLine, productScale, buyPrice, msrp)
VALUES
('S10_1678', '1969 Harley Davidson', 'Motorcycles', '1:10', 48, 95),
('S10_1949', '1952 Alpine Renault', 'Classic Cars', '1:10', 99, 214),
('S10_2016', '1996 Moto Guzzi V10', 'Motorcycles', '1:10', 50, 119),
('S10_4698', '2003 Harley Davidson Eagle', 'Motorcycles', '1:10', 60, 147),
('S12_1099', '1968 Ford Mustang', 'Classic Cars', '1:12', 65, 125),
('S12_1108', '2001 Ferrari Enzo', 'Classic Cars', '1:12', 75, 145),
('S12_2823', '2002 Suzuki XREO', 'Motorcycles', '1:12', 55, 150),
('S18_1342', '1937 Lincoln Berline', 'Vintage Cars', '1:18', 61, 103),
('S18_1367', '1936 Mercedes Benz 500K', 'Vintage Cars', '1:18', 22, 41),
('S18_1662', '1980s Black Hawk', 'Planes', '1:18', 52, 90);

INSERT INTO customers
(customerName, contactLastName, city, country)
VALUES
('ABC Motors', 'Smith', 'Chennai', 'India'),
('Classic Wheels', 'Kumar', 'Bangalore', 'India'),
('Speed Auto', 'Brown', 'Mumbai', 'India'),
('Royal Cars', 'Raj', 'Madurai', 'India'),
('Metro Vehicles', 'Wilson', 'Delhi', 'India'),
('Star Motors', 'Ravi', 'Coimbatore', 'India'),
('Green Auto', 'Taylor', 'Hyderabad', 'India'),
('Prime Cars', 'Kumar', 'Kochi', 'India');



INSERT INTO orderdetails
(orderDate, requiredDate, shippedDate, progress, customerNumber)
VALUES
('2026-08-01', '2026-08-10', '2026-08-05', 'Shipped', 1),
('2026-08-03', '2026-08-12', '2026-08-07', 'Shipped', 2),
('2026-08-05', '2026-08-15', '2026-08-09', 'Shipped', 3),
('2026-08-08', '2026-08-18', NULL, 'In Process', 4),
('2026-08-10', '2026-08-20', '2026-08-14', 'Shipped', 5),
('2026-08-12', '2026-08-22', NULL, 'In Process', 6),
('2026-08-15', '2026-08-25', '2026-08-20', 'Shipped', 7),
('2026-08-18', '2026-08-28', NULL, 'In Process', 8);


INSERT INTO payment
(customerNumber, checkNumber, paymentDate, amount)
VALUES
(1, 'CHK10001', '2026-08-06', 404),
(2, 'CHK10002', '2026-08-08', 607),
(3, 'CHK10003', '2026-08-10', 437),
(4, 'CHK10004', '2026-08-12', 600),
(5, 'CHK10005', '2026-08-15', 329),
(6, 'CHK10006', '2026-08-18', 180),
(7, 'CHK10007', '2026-08-21', 475),
(8, 'CHK10008', '2026-08-23', 375);

select* from productlines;

select* from products;
DESCRIBE products;

DROP TABLE payment;
DROP TABLE orderdetails;
DROP TABLE products;
DROP TABLE customers;
DROP TABLE productlines;
drop 