1.
CREATE TABLE employee
(
    Employee_id INT , 
    Employee_Name   TEXT,
    Department  TEXT
);

2.INSERT INTO employee (employee_id, employee_name, department)
VALUES (4, 'Marcus Garcia', 'Product'), 
       (5, 'Samantha Park', 'Hr');

3.insert into employee(Employee_id, Employee_Name, Department)
values (6, 'Brandon Kim', 'Operations');

4.INSERT INTO employee (Id,Name,Age,Address)
VALUES  (1, 'John Smith', 25,  '123 Main St'),
        (2, 'Sarah Johnson', 30,'456 Broadway');

SELECT * FROM employee; 

5.SELECT * from employee;

6.ALTER TABLE employee
ADD COLUMN Designation TEXT default NULL;

select * from employee;

7.UPDATE employee
SET Department = 'Hr'
where Employee_id=02;

select * from employee;

8.
ALTER TABLE employee
ADD COLUMN Hourly_pay INT default 100;

select * from employee;

9.UPDATE employee
SET Hourly_pay=150
where Department = 'Hr';

select * from employee;

10.DELETE FROM employee
WHERE Department='Hr';

select * from employee;