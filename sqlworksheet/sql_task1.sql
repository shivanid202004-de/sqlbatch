create  database studentdetail;

use studentdetail;
-- Student with columns id, name, age, department and city.
create table student(
student_id int primary key auto_increment,
student_name varchar(50),
age tinyint,
department varchar(60),
city varchar(60)
);

-- Insert 5 student records into the Student table.

insert into student 
value(3039,"shivani",22,"csbs","madurai"),
(3040, "Arun", 23, "CSE", "Chennai"),
(3041, "Priya", 21, "IT", "Coimbatore"),
(3042, "Karthik", 24, "ECE", "Trichy"),
(3043, "Divya", 22, "EEE", "Salem");


-- Update the department of the student whose ID is 3040 to Java.
update student set department= "java" where student_id=3040;

SELECT * FROM student;

-- Delete the student record whose ID is 3043.

delete from student where student_id=3043;

-- Display all student records
SELECT * FROM student;
