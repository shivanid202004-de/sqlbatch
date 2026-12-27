-- dcl((data control language)
-- grant ,revoke


-- operator and filter (and , or) 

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
(111, 'Shivani', 22, 'shivani@gmail.com', 'Computer Science',8848345343),
(112, 'Arun', 23, 'arun@gmail.com', 'Information Technology',7834784974),
(113, 'Priya', 21, 'priya@gmail.com', 'Electronics',4368242947),
(114, 'Karthik', 24, 'karthik@gmail.com', 'Mechanical',5782394280),
(115, 'Divya', 22, 'divya@gmail.com', 'Civil',5792578932);

-- and 
select * from student 
where student_name ="shivani" and age =22 and department= "computer science";

-- or
select * from student 
where student_name ="shivani" or age =20 or department= "computer science";

-- xor 
select * from student 
where student_name ="arun" xor department ="civil";

-- combine operation:

select * from student
where student_name="shivani" and department="computer science" or department="information technology" xor age= 24;


-- between ,in ,not in 

select * from student where student_id  in(111,113,114);

select * from  student where student_id not in(112,115);

select * from student where student_id between 111 and 116;
