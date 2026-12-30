-- Stored Procedure: Create a procedure that accepts DepartmentID and returns total employees, average salary, and highest salary. 
Delimiter //
create procedure hexa_department(in h_dept_id int)
begin
 select count(emp_id) as total_employee, avg(salary) as avg_salary, max(Salary) as high_salary  from  employee where dept_id = h_dept_id;
end//
delimiter;

call hexa_department(102);

-- Stored Procedure: Create a procedure that performs employee insertion and display,delete

delimiter//
create procedure emp_info(IN p_operation VARCHAR(20),
in emp_id int, in emp_name varchar(20),in emp_ip varchar(20)
)
begin
    IF p_operation = 'INSERT' THEN

        INSERT INTO employee(emp_id_e, emp_name_e, emp_dept_e)
        VALUES(p_emp_id, p_emp_name, p_emp_dept);

    ELSEIF p_operation = 'DISPLAY' THEN

        SELECT * FROM employee;

    ELSEIF p_operation = 'DELETE' THEN

        DELETE FROM employee
        WHERE emp_id_e = p_emp_id;

    ELSE

        SELECT 'Invalid operation' AS message;

    END IF;
end//
delimiter;
CALL emp_info('INSERT', 1, 'Ravi', 'IT');
CALL emp_info('DISPLAY', NULL, NULL, NULL);


