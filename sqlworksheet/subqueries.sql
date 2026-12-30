-- Find employees earning more than average salary.

select * from employee where salary >(select avg(salary) from employee);

-- Find second highest salary from Employees table.

select distinct salary from employee order by salary desc limit 1 offset 1;

-- Find students whose age is greater than average age of all students.

select * from student where age>(select avg(age) from student);

-- Find customers who placed orders above average order amount.

select * from orders where amount > (select avg(amount) from orders );

-- Find employees working in the same department as 'Ravi'.

select * from employee where department =(select department from employee where emp_name ="ravi");

-- Find departments having highest average salary.
select department ,avg(salary) as avg_salary from employee group by department  having avg(salary)=(select max(avg_salary) from (select avg(salary) as avg_salary from employee 
 group by department )as dept_avg );
