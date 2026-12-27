CREATE DATABASE sql_alter_practice;
USE sql_alter_practice;

create table student(
student_id int primary key auto_increment,
student_name varchar(50) not null,
age tinyint,
email varchar(100) not null,
department varchar(60),
city varchar(60)
);

insert into student(student_id,student_name,age,email,department,city)
values
(1, 'Arun', 20, 'arun@gmail.com', 'Computer Science', 'Coimbatore'),
(2, 'Priya', 19, 'priya@gmail.com', 'IT', 'Madurai'),
(3, 'Karthik', 22, 'karthik@gmail.com', 'ECE', 'Bangalore'),
(4, 'Divya', 21, 'divya@gmail.com', 'Computer Science', 'Salem'),
(5, 'Rahul', 18, 'rahul@gmail.com', 'IT', 'Trichy'),
(6, 'Meena', 24, 'meena@gmail.com', 'ECE', 'Madurai'),
(7, 'Vijay', 25, 'vijay@gmail.com', 'IT', 'Coimbatore'),
(8, 'Sneha', 20, 'sneha@gmail.com', 'Computer Science', 'Chennai');


CREATE TABLE employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    age INT CHECK (age >= 18),
    department VARCHAR(50),
    job_role VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50) DEFAULT 'Chennai',
    joining_date DATE,
    experience INT,
    performance_score INT,
    email VARCHAR(100) UNIQUE
);

insert into employee
(emp_name, gender, age, department, job_role, salary,
 city, joining_date, experience, performance_score, email) VALUES
('Arun', 'Male', 25, 'IT', 'Developer', 30000, 'Chennai', '2022-01-15', 2, 85, 'arun@gmail.com'),
('Priya', 'Female', 28, 'IT', 'Developer', 45000, 'Bangalore', '2021-03-10', 4, 90, 'priya@gmail.com'),
('Karthik', 'Male', 30, 'HR', 'HR Manager', 50000, 'Chennai', '2020-06-20', 6, 88, 'karthik@gmail.com'),
('Divya', 'Female', 24, 'HR', 'HR Executive', 25000, 'Coimbatore', '2023-02-12', 1, 78, 'divya@gmail.com'),
('Ravi', 'Male', 32, 'IT', 'Team Lead', 60000, 'Chennai', '2019-07-18', 8, 95, 'ravi@gmail.com'),
('Meena', 'Female', 27, 'Finance', 'Accountant', 35000, 'Madurai', '2021-11-05', 3, 82, 'meena@gmail.com'),
('Suresh', 'Male', 29, 'Finance', 'Financial Analyst', 45000, 'Chennai', '2020-09-14', 5, 89, 'suresh@gmail.com'),
('Anitha', 'Female', 26, 'IT', 'Data Analyst', 40000, 'Bangalore', '2022-05-22', 3, 91, 'anitha@gmail.com'),
('Vijay', 'Male', 35, 'Sales', 'Sales Manager', 55000, 'Chennai', '2018-04-11', 10, 87, 'vijay@gmail.com'),
('Sneha', 'Female', 23, 'Marketing', 'Marketing Executive', 28000, 'Coimbatore', '2023-08-19', 1, 80, 'sneha@gmail.com'),
('Rahul', 'Male', 31, 'IT', 'Developer', 45000, 'Hyderabad', '2020-12-01', 6, 92, 'rahul@gmail.com'),
('Kavya', 'Female', 29, 'HR', 'HR Executive', 30000, 'Chennai', '2021-07-25', 4, 84, 'kavya@gmail.com'),
('Manoj', 'Male', 27, 'Finance', 'Accountant', 35000, 'Bangalore', '2022-03-16', 3, 86, 'manoj@gmail.com'),
('Nisha', 'Female', 33, 'Marketing', 'Marketing Manager', 50000, 'Chennai', '2019-10-08', 8, 93, 'nisha@gmail.com'),
('Ajay', 'Male', 26, 'Sales', 'Sales Executive', 30000, 'Madurai', '2022-09-13', 2, 79, 'ajay@gmail.com'),
('Pooja', 'Female', 30, 'IT', 'Data Analyst', 50000, 'Chennai', '2020-02-28', 5, 94, 'pooja@gmail.com'),
('Santhosh', 'Male', 28, 'HR', 'Recruiter', 35000, 'Bangalore', '2021-05-17', 4, 81, 'santhosh@gmail.com'),
('Lakshmi', 'Female', 25, 'Finance', 'Financial Analyst', 40000, 'Chennai', '2023-01-09', 2, 88, 'lakshmi@gmail.com'),
('Gokul', 'Male', 34, 'Sales', 'Sales Manager', 60000, 'Hyderabad', '2018-11-21', 9, 96, 'gokul@gmail.com'),
('Ramya', 'Female', 27, 'Marketing', 'Marketing Executive', 30000, 'Coimbatore', '2022-06-14', 3, 85, 'ramya@gmail.com'),
('Dinesh', 'Male', 29, 'IT', 'Developer', 40000, 'Chennai', '2021-08-30', 4, 89, 'dinesh@gmail.com'),
('Swathi', 'Female', 31, 'Finance', 'Finance Manager', 55000, 'Bangalore', '2019-04-15', 7, 92, 'swathi@gmail.com'),
('Mohan', 'Male', 24, 'Sales', 'Sales Executive', 25000, 'Madurai', '2023-07-12', 1, 76, 'mohan@gmail.com'),
('Harini', 'Female', 28, 'IT', 'Data Analyst', 45000, 'Chennai', '2021-12-05', 4, 90, 'harini@gmail.com'),
('Prakash', 'Male', 36, 'HR', 'HR Manager', 60000, 'Hyderabad', '2017-09-19', 11, 97, 'prakash@gmail.com'),
('Deepa', 'Female', 26, 'Marketing', 'Marketing Executive', 28000, 'Chennai', '2022-10-27', 2, 83, 'deepa@gmail.com'),
('Naveen', 'Male', 30, 'IT', 'Team Lead', 60000, 'Bangalore', '2019-01-23', 7, 95, 'naveen@gmail.com'),
('Keerthi', 'Female', 29, 'Sales', 'Sales Executive', 35000, 'Chennai', '2021-04-07', 4, 86, 'keerthi@gmail.com'),
('Bala', 'Male', 27, 'Finance', 'Accountant', 30000, 'Coimbatore', '2022-12-11', 2, 80, 'bala@gmail.com'),
('Aishwarya', 'Female', 32, 'Marketing', 'Marketing Manager', 55000, 'Bangalore', '2018-08-16', 8, 94, 'aishwarya@gmail.com');


-- Write a query to add a UNIQUE constraint to the email column and drop the existing NOT NULL constraint from a column.

alter table student add constraint unique_email unique(email);
desc  student;

-- Add a CHECK constraint to ensure that student age is greater than 18.

alter table student add constraint check_student_age check(age>=18);

-- Modify a column using ALTER TABLE and add a DEFAULT constraint with the value 'Chennai'.
ALTER TABLE student
MODIFY COLUMN city VARCHAR(50) DEFAULT 'Chennai';

alter table student modify  column city varchar(60) default "chennai";

-- Find the SUM, AVG and COUNT of employee salaries from an employee table.
select sum(salary) as total_salary ,avg(salary) as average_salary ,count(salary) as total_count from employee;

-- Find the MAX and MIN salary from an employee table and display the total number of employees in each department.

-- select max(salary) as max_salary ,min(salary) as min_salary from employee;

-- select department ,count(*)  as total_employee from employee  group by department;

select department , max(salary) as max_salary ,min(salary) as min_salary ,count(*) as total_emp  from employee group by department;

