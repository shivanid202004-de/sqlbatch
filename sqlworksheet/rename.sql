-- ddl data definition language(create,drop,trincate,alter=>modify,change,rename)
-- alter
use mysqllearning;
create table staffs(
staff_id int,
staffname varchar(20),
qulification varchar(30),
age tinyint,
experience int
);

insert into staffs
value(204,"priya","phd",28,5),
(205, "Arun", "B.Tech", 25, 3),
(206, "Divya", "MBA", 30, 7),
(207, "Karthik", "MCA", 27, 4),
(208, "Sneha", "M.Sc", 24, 2),
(209, "Rahul", "B.E", 29, 6),
(210, "Meena", "M.Com", 32, 8),
(211, "Vijay", "BCA", 26, 3),
(212, "Anitha", "M.Tech", 31, 9),
(213, "Suresh", "B.Sc", 23, 1);

select * from staffs
SELECT staffname, experience
FROM staffs;

alter table staffs add column clgname varchar(70);
select * from staffs
alter table stafss add column joindate date after staffname; -- specify colunm using (after,first) to place the column name 

-- alter rename table rename and column
-- table name 
ALTER TABLE staffs
RENAME COLUMN clgname TO collegename;



INSERT INTO staffs (clgname)
VALUES
('Anna University'),
('Bharathiar University'),
('Madras University'),
('SRM University'),
('VIT University'),
('Periyar University'),
('Alagappa University'),
('Amrita University'),
('Bharathidasan University'),
('Saveetha University');


desc staffs;
-- rename column name and table name chnage pannururath
-- modify =>datatype change =>column name ,datatype

alter table staffs modify column staffname varchar(60); 
ALTER TABLE staffs RENAME COLUMN collegename TO clgname;

select* from staffs


-- truncate (erase  all record)
