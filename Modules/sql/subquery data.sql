Create database subquery;
use subquery;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'HR', 'New York'),
(2, 'Finance', 'London'),
(3, 'IT', 'San Francisco'),
(4, 'Marketing', 'Chicago');


select * from departments;


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    dept_id INT,
    join_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO employees (emp_id, name, salary, dept_id, join_date) VALUES
(101, 'Alice', 50000, 1, '2018-01-15'),
(102, 'Bob', 60000, 2, '2019-03-12'),
(103, 'Charlie', 55000, 1, '2020-06-25'),
(104, 'David', 70000, 3, '2017-11-04'),
(105, 'Emma', 75000, 2, '2021-09-30'),
(106, 'Frank', 80000, 3, '2020-08-17'),
(107, 'Grace', 52000, 4, '2019-10-01'),
(108, 'Henry', 62000, 4, '2021-12-01'),
(109, 'Irene', 58000, 1, '2022-02-14'),
(110, 'Jack', 82000, 3, '2018-07-19'),
(111, 'Kelly', 56000, 1, '2021-05-23'),
(112, 'Leo', 73000, 2, '2019-01-11'),
(113, 'Maya', 77000, 2, '2018-09-13'),
(114, 'Nate', 79000, 3, '2022-01-01'),
(115, 'Olivia', 53000, 4, '2017-04-20'),
(116, 'Paul', 62000, 1, '2020-10-18'),
(117, 'Queenie', 85000, 3, '2023-03-10'),
(118, 'Ron', 66000, 2, '2020-12-25'),
(119, 'Sarah', 59000, 4, '2021-06-15'),
(120, 'Tom', 78000, 3, '2022-07-07');

select * from employees;

/*
Subquery types:
	1. single row
    2. multi row
    3. multi-column
    4. scaler
    5. coorelated
    6. nested
*/


#1. single row subquery:
#Q2: find the employees who earn more than average salary
SELECT 
    *
FROM employees
WHERE
    salary > (SELECT 
				AVG(salary)
			FROM employees);
            
            

#2. multi-row subquery
#Q2:find the employees who work in departments located in london
select 
	name
from employees
where 
	dept_id in (select dept_id
				from departments
				where location='London');
			
#Q3:find the employees who work in departments located in london & New york.
select 
	name
from employees
where 
	dept_id in (select dept_id
				from departments
				where location in ('London', 'New york'));
                
                

#3. multi-column subquery: compare multiple columns at once.
select name
from employees
where (dept_id,salary) in (	select dept_id, max(salary)
							from employees
							group by dept_id);
                            
                            
                            
#4. scaler subquery: returns one single value per row, used in select clause.	
#Q4. show employees & their respective department
select 
	name,
    (select dept_name
		from departments
        where departments.dept_id=employees.dept_id) Department
from employees;


#5. coorelated subquery: subquery depends on each row of outer query. 
select name, salary
from employees e
where salary> (select avg(salary)
				from employees
                where dept_id=e.dept_id);
                
                
                
#6. Nested subquery: query inside query
#Q5. find the employees who work in the department located in the same place as Finance.
select name
from employees
where dept_id=(	select dept_id
				from departments
				where location = (	select location
									from departments 
									where dept_name='Finance'));

