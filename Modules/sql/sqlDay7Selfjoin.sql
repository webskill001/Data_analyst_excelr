Use Joins;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT
);

INSERT INTO employees (employee_id, employee_name, manager_id) VALUES
    (1, 'John Doe', NULL),  -- Assuming John Doe is a manager and has no manager (NULL)
    (2, 'Jane Smith', 1),   -- Jane Smith reports to John Doe (manager_id = 1)
    (3, 'Michael Johnson', 1),  -- Michael Johnson also reports to John Doe (manager_id = 1)
    (4, 'Emily Brown', 2);   -- Emily Brown reports to Jane Smith (manager_id = 2)

select * from employees;


-- self join -- 
select
	e1. employee_name,
    e2.employee_name manager_name
from 
	employees e1
left join
	employees e2
on e1.manager_id=e2.employee_id;




use classicmodels;
select * from orders;
select * from orderdetails;




select
c.customerNumber,
c.customerName,
o.orderNumber,
p.Productname,
od.priceEach,
od.QuantityOrdered
from
	orders o
inner join
	orderdetails od
on 
	o.orderNumber=od.orderNumber
inner join
	products p
on 
	p.productCode=od.productCode
inner join
	customers c 
on 
	c.customerNumber=o.customerNumber;




















