 -- contraints (primary key ,foreign key,not null key, null ,check,auto increment)
 
 use mysqllearning;
 
create table employee(
emp_id int primary key auto_increment ,
working_time  varchar(20)  default "not assign time",
phoneno bigint   ,
emp_name varchar(100) not null,
age int constraint age_check check(18<=age),
constraint phone_unique unique key(phoneno)
);

insert into employee(phoneno,emp_name,age) value(1234567658,"mic",18);
insert into employee(phoneno,emp_name,age,working_time) value(1234567657,"kumar",18,"12:30");
insert into employee(emp_id,phoneno,emp_name,age,working_time) 
value(4,1234567659,"kumar",18,"12:30");
insert into employee(emp_id,phoneno,age,working_time) 
value(4,1234567659,18,"12:30");

desc employee;

select * from employee;


-- alter and then drop
-- modify  =>not null or null
alter table employee alter column working_time  drop default;