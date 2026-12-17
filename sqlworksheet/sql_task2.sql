-- 1.student database
create database college;
use  college;

create table student(
student_id int primary key,
student_name varchar(20) not null, 
age bigint check(age>=20),
email varchar(50) unique key,
department varchar(80),
phonenumber int unique key
);

insert into student value
(111, 'Shivani', 22, 'shivani@gmail.com', 'Computer Science'),
(112, 'Arun', 23, 'arun@gmail.com', 'Information Technology'),
(113, 'Priya', 21, 'priya@gmail.com', 'Electronics'),
(114, 'Karthik', 24, 'karthik@gmail.com', 'Mechanical'),
(115, 'Divya', 22, 'divya@gmail.com', 'Civil');

update student set department="ece" where student_id=113;

-- 2.employee database 

create database employeedb;
use employeedb;

create table employee(
emp_id int primary key,
emp_name  varchar(30) not null,
salary int ,
joining_date date,
city varchar(40)

);

insert into employee value 
(101, 'Shivani', 25000, '2024-01-15', 'Chennai'),
(102, 'Arun', 30000, '2023-06-20', 'Bangalore'),
(103, 'Priya', 28000, '2024-03-10', 'Coimbatore'),
(104, 'Karthik', 35000, '2022-11-05', 'Chennai'),
(105, 'Divya', 40000, '2021-08-12', 'Madurai');

select * from employee;
update employee set salary =60000 where emp_id =101;
delete from employee  where emp_id= 105;
alter table employee add column experience int;

alter table employee modify  column  salary decimal(10,2);

desc employee;


-- 3.Product Database 

create database productdb;
use productdb;

create table product(
product_id int primary key,
product_name varchar(30),
price int not null,
quantity int,
category varchar(50)

);


insert into product 
value
(1, 'Laptop', 55000, 10, 'Electronics'),
(2, 'Mouse', 500, 25, 'Accessories'),
(3, 'Keyboard', 1200, 15, 'Accessories'),
(4, 'Smartphone', 25000, 8, 'Electronics'),
(5, 'Chair', 3000, 12, 'Furniture');

select *from product;

select price,category from product where price >1000 ;

select category from product where category ="electronics";

select product_name,price from product where price between 500 and 4000;

select product_name ,price from product order by price desc;


-- bank database --dcl ,tcl

create database bankdb;

use bankdb;

create table account(
account_id int primary key,
account_holder varchar(20),
balance int,
branch varchar(20)

);

grant select ,insert  on bankdb.* to "new_user";
revoke insert on bankdb.* from "new_user";


start transaction;
insert into  account (account_id, account_holder, balance, branch)
VALUES
(108, 'Shivani', 25000, 'Chennai'),
(109, 'Arun', 40000, 'Bangalore');

savepoint insert1;

update account set balance= 35000 where account_id =108;
update account set account_holder="praveen" where account_id=109;
savepoint update2;

rollback to savepoint insert1;

update account set account_holder="praveen raja" where account_id=102;
rollback to savepoint update2;


commit;
select * from account;


-- 5.Hospital Database -all sql constraint and commands 

create database hospitaldb;

use hospitaldb;

create table patient(
patient_id int primary key,
patient_name varchar(20) not null,
age int check(age>18),
email varchar(50) unique key,
doctor_id int not null,
fees int
);










