use sheetsqldb;
-- Create a STUDENT table with Student_ID, Name, Department, and Phone_Number. Student_ID must be the
-- PRIMARY KEY.
CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    student_Name VARCHAR(50),
    Department VARCHAR(50),
    Phone_Number VARCHAR(15)
);

INSERT INTO STUDENT VALUES
(1, 'Arun', 'IT', '9876543210'),
(2, 'Priya', 'HR', '9876543211'),
(3, 'Karthik', 'Finance', '9876543212'),
(4, 'Divya', 'IT', '9876543213'),
(5, 'Ravi', 'Marketing', '9876543214');

select * from student;

-- Add a new column Email to the EMPLOYEE table

alter table student add column email varchar(30);

-- Remove the Temporary_Address column from the CUSTOMER table.

alter table customer drop  column  temporary_address;

-- Rename the table TEACHER_DETAILS to STAFF_DETAILS.
rename table teacher_details to staff_details;


-- Create a PATIENT table with Patient_ID as PRIMARY KEY and Age greater than 0

create table patient (
patient_id int primary key,
patient_name varchar(40),
age  int check (age>0)


);



-- DML Questions:

-- Insert a new product record into the PRODUCTS table.
CREATE TABLE PRODUCTS (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Quantity INT
);

INSERT INTO PRODUCTS VALUES
(101, 'Laptop', 'Electronics', 55000, 10),
(102, 'Mouse', 'Accessories', 500, 25),
(103, 'Keyboard', 'Accessories', 1200, 15),
(104, 'Mobile', 'Electronics', 25000, 8),
(105, 'Headphones', 'Accessories', 2000, 20);

INSERT INTO PRODUCTS
VALUES (106, 'Monitor', 'Electronics', 12000, 12);


-- Increase the salary of employee ID 101 by 5000. 

update employee set salary= salary+5000 where emp_id=101;

--  Delete the patient record whose Patient_ID is 205.
delete from patient where patient_id =205;

-- Update all student department names from 'IT' to 'Information Technology'.
update student  set department =" information technology" where department="IT";

-- Correct the wrong department name in the EMPLOYEE table using UPDATE query
update employee set department="finance" where emp_id =103;

-- DQL Questions:

-- Display all employee records whose salary is greater than 50000.

select * from employee where salary>50000;

-- Display only Book_Name and Author_Name from the BOOKS table

select book_name ,author_name from book;

-- Display all products sorted by price in descending order

select * from products order by price desc;

-- Count the total number of students in each department using GROUP BY.

select department ,count(student) as total_number from employee group by department;

-- Display all passengers whose ticket status is 'Confirmed'

select * from passengers where status="confirmed";

-- Constraints Questions:

-- Ensure every Employee_ID in the EMPLOYEE table is unique.
CREATE TABLE EMPLOYEE (
    Employee_ID INT,
    Employee_Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    UNIQUE (Employee_ID)
);

INSERT INTO EMPLOYEE VALUES
(101, 'Arun', 'IT', 30000),
(102, 'Priya', 'HR', 35000),
(103, 'Karthik', 'Finance', 40000),
(104, 'Divya', 'IT', 45000);

INSERT INTO EMPLOYEE VALUES
(101, 'Ram', 'IT', 25000);


--  Ensure student age cannot be less than 18 using CHECK constraint.

CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Age INT CHECK (Age >= 18),
    Department VARCHAR(50)
);

INSERT INTO STUDENT VALUES
(1, 'Arun', 20, 'IT'),
(2, 'Priya', 22, 'HR'),
(3, 'Karthik', 19, 'Finance'),
(4, 'Divya', 25, 'IT');

INSERT INTO STUDENT VALUES
(6, 'Ram', 15, 'IT');


-- Ensure Account_Number cannot contain NULL values.
CREATE TABLE ACCOUNT (
    Account_ID INT PRIMARY KEY,
    Account_Number VARCHAR(20) NOT NULL,
    Account_Holder VARCHAR(50),
    Balance DECIMAL(10,2)
);

INSERT INTO ACCOUNT VALUES
(1, 'ACC1001', 'Arun', 25000),
(2, 'ACC1002', 'Priya', 30000),
(3, 'ACC1003', 'Karthik', 40000);

--  Connect STUDENT and COURSE tables using FOREIGN KEY constraint.

CREATE TABLE COURSE (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50)
);

INSERT INTO COURSE VALUES
(101, 'Python'),
(102, 'SQL'),
(103, 'Java'),
(104, 'Power BI'),
(105, 'Excel');

CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Age INT,
    Course_ID INT,
    FOREIGN KEY (Course_ID)
    REFERENCES COURSE(Course_ID)
);

INSERT INTO STUDENT VALUES
(1, 'Arun', 22, 101),
(2, 'Priya', 23, 102),
(3, 'Karthik', 21, 103),
(4, 'Divya', 24, 104),