create database mysqllearning;
use mysqllearning;
create table studentfb(
studentid int,
studentname varchar(20),
age tinyint,
phone bigint,
clg varchar(50),
`date`date  -- datatype column name assign =>``
);

-- dml(data manipulation language)

insert into studentfb 
value(1,"shivani",22,8838799003,"abc","2025-03-12"),
(2,"praveen",23,9655643863,"SIT","2026-09-12");
select * from studentfb;


