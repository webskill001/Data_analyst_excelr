create database joins;

use joins;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT
);

-- Create the grades table 

CREATE TABLE grades (
    grade_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    grade INT
 
);

INSERT INTO students (student_id, name, age) VALUES
    (1, 'John Doe', 18),
    (2, 'Jane Smith', 17),
    (3, 'Michael Johnson', 16),
    (4, 'ketty Doe', 20),
    (5,'Angel Smith',21);
    
INSERT INTO grades (grade_id, student_id, subject, grade) VALUES
    (1, 1, 'Math', 90),
    (2, 1, 'Science', 85),
    (3, 2, 'Math', 88),
    (4, 2, 'Science', 92),
    (5, 3, 'Math', 95),
    (6, 3, 'Science', 87),
    (7, 6, 'Math', 90),
    (8, 7, 'Science', 85);




SELECT * from grades;
select * from students;




-- inner joins-- 
select 
	s.name,
    g.subject,
    g.grade
from students s
inner join grades g
on 
	s.student_id=g.student_id;
    
    
    
    
-- left joins-- 
select 
	*
from students s
left join grades g
on 
	s.student_id=g.student_id;
    
    




-- right joins-- 
select 
	*
from students s
right join grades g
on 
	s.student_id=g.student_id;
    
    
select * from grades;
    
    
/*
union and union all

union: returns unique records from both the tables
union all: return all records from both the tables. don't care repeatation. 

Full join is not present in sql but we can achive using union=left+right(join)
*/


    
select 
	*
from students s
left join grades g
on 
	s.student_id=g.student_id
union
select 
	*
from students s
right join grades g
on 
	s.student_id=g.student_id;
    
    
    
/*
cross join:
	returns all the possibilities from both the tables

*/
    
select 
	s.size_name,
    c.color_name
from 
	colors c
cross join
	sizes s;
    
    
    
    
use classicmodels;

select * from customers;
select * from orders;
select * from orderdetails;


select 
	c.customerNumber,
    c.customerName,
    c.country,
    c.creditLimit,
    o.status
from customers c
inner join
	orders o
on
	o.customerNumber = c.customerNumber;
    
    
    
    
/*
joins 3 tables
customers
orders
orderDetails

*/
    
select 
	c.customerNumber,
    c.customerName,
    c.country,
    c.creditLimit,
    o.status,
    od.quantityOrdered
from customers c
inner join
	orders o
on
	o.customerNumber = c.customerNumber
inner join
	orderDetails od
on
	od.orderNumber = o.orderNumber;
    
    
    
    
    
select 
	c.customerNumber,
    c.customerName,
    c.country,
    c.creditLimit,
    o.status,
    od.quantityOrdered
from customers c
inner join
	orders o
inner join
	orderDetails od
on
	o.customerNumber = c.customerNumber and 
	od.orderNumber = o.orderNumber;
    
    
    
    
#using group by
/*
3 tables joins and group by to get unique records from orderDetails table.

*/

select 
	c.customerNumber,
    c.customerName,
    c.country,
    sum(c.creditLimit) total_creditlimit,
    o.status,
    sum(od.quantityOrdered) total_qty
from customers c
inner join
	orders o
inner join
	orderDetails od
on
	o.customerNumber = c.customerNumber and 
	od.orderNumber = o.orderNumber
group by
	c.customerNumber,
    c.customerName,
    c.country,
    o.status
order by 
	sum(c.creditLimit);
    
    
    
    
#lab session 7 from homework 
select 
	c.customerNumber,
    c.customerName,
    sum(od.quantityOrdered*od.priceEach) Sales
from customers c
inner join
	orders o
inner join
	orderDetails od
on
	o.customerNumber = c.customerNumber and 
	od.orderNumber = o.orderNumber
group by
	c.customerNumber,
    c.customerName
order by
	Sales desc;
    
    