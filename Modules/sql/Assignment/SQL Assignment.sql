use classicmodels;

#Q1. SELECT clause with WHERE, AND, DISTINCT, Wild Card (LIKE)
#a
select 
	employeeNumber,
    firstName,
    lastName
from employees
where 
	reportsTo=1102 and
    jobTitle = 'Sales Rep';

#b
select 
	distinct ProductLine 
from products
where 
	ProductLine like '% cars';
    
    
   
   
   
   
   
   
   
   
   
#Q2 CASE STATEMENTS for Segmentation
select 
	customerNumber,
    customerName,
    case
		when country in ('USA','Canada') then 'North America'
        when country in ('UK','France','Germany') then 'Europe'
        else 'Other'
	end as CustomerSegment
from customers;













#Q3 Group By with Aggregation functions and Having clause, Date and Time functions
#a
select 
	productCode,
    sum(quantityOrdered)
from orderdetails
group by productCode
order by sum(quantityOrdered) desc
limit 0,10;

#b
select 
	monthname(paymentDate) payment_month,
    count(customerNumber) num_payments
from payments
group by payment_month
having num_payments > 20
order by num_payments desc;





    
    
  
  
  
#Q4. CONSTRAINTS: Primary, key, foreign key, Unique, check, not null, default
create database Customers_Orders;
use Customers_Orders;

#a
create table customers(
	customer_id int primary key auto_increment,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(255) unique not null,
    phone_number varchar(20)
);
desc customers;

#b
create table Orders(
	order_id int primary key auto_increment,
    customer_id int not null,
    order_date timestamp not null,
    total_amount decimal(10,2) not null check(total_amount>0),
    foreign key (customer_id) references customers(customer_id)
    on delete cascade
    on update cascade
);
desc orders;
    
    










#Q5. JOINS
use classicmodels;
select 
	c.country,
    count(o.orderNumber) order_count
from customers c
inner join orders o
where c.customerNumber = o.customerNumber
group by c.country
order by order_count desc
limit 0,5;













#Q6. SELF JOIN
create table project(
	EmployeeID int primary key auto_increment,
    FullName varchar(50) not null,
    Gender varchar(6) check(Gender in ('Male','Female')),
    ManagerID int 
);

insert into project(FullName, Gender, ManagerID) 
value('Pranaya','Male',3),
	('Priyanka','Female',1),
    ('Preety','Female',null),
    ('Anurag','Male',1),
    ('Sambit','Male',1),
    ('Rajesh','Male',3),
    ('Hina','Female',3);
select * from project;

select 
	p1.FullName Manager_name,
	p2.FullName Employee_name
from project p1
inner join project p2
where p2.managerID = p1.EmployeeID
order by Manager_name;










#Q7. DDL Commands: Create, Alter, Rename
create table facility(
	facility_ID int,
    Name varchar(100),
    State varchar(100),
    Country varchar(100)
);

alter table facility
	modify column facility_ID int primary key auto_increment,
    add column City varchar(100) not null after Name;

desc facility;









#Q8. views in SQL
create view product_category_sales as 
	select 
		p.productLine,
		sum(od.priceEach*od.quantityOrdered) total_sales,
		count(distinct o.orderNumber) number_of_orders
	from orderdetails od
	inner join products p
	inner join orders o
	where od.productCode = p.productCode and od.orderNumber = o.orderNumber
	group by 
		p.productLine;













#Q9. Stored Procedures in SQL with parameters
delimiter //
create procedure Get_country_payments(in y int, in _country varchar(100))
	begin
		select 
			year(p.paymentDate) _Year,
			c.country,
			concat(round(sum(p.amount)/1000),'K') Total_amount
		from payments p
		inner join customers c
		on
			p.customerNumber = c.customerNumber and 
			year(p.paymentDate) = y and 
			c.country=_country
		group by _Year, c.country;
end //

call Get_country_payments(2003,'France');










#Q10. Window functions - Rank, dense_rank, lead and lag
#a
select 
	c.customerName,
    count(o.orderNumber) Order_count,
    dense_rank() over(order by count(o.orderNumber) desc)
from customers c
inner join orders o
on c.customerNumber = o.customerNumber
group by c.customerName
order by Order_count desc;

#b
select 
	year(orderDate) _Year,
    monthname(orderDate) _Month,
    count(*) Total_orders,
    concat(round((count(*)-lag(count(*)) over(order by year(orderDate), month(orderDate)))/
		lag(count(*)) over(order by year(orderDate), month(orderDate))*100),'%') Percent_YoY_change
from orders
group by 
	year(orderDate),
    monthname(orderDate),
    month(orderDate)
order by 
	year(orderDate),
    month(orderDate);
 
 
 
 
 
 
 
 
 
 
 

#Q11. Subqueries and their applications
select 
	productLine,
    count(productCode) Total
from products
where buyPrice>(select avg(buyPrice) from products)
group by productLine
order by Total desc;









#Q12. error handling in sql
create table Emp_EH(
	EmpID int primary key,
    EmpName varchar(100) not null,
    EmailAddress varchar(100) unique not null
);
desc emp_eh;

#declaring procedure for exception handling
delimiter //
create procedure exception_handling(in id int, 
									in _name varchar(100), 
                                    in email varchar(100))
	begin
		declare exit handler for SQLEXCEPTION select 'Error occured' message;
        insert into emp_eh values(id, _name, email);
        select * from emp_eh;
end //

call exception_handling(1,'nitin','nitin@gmail.com');
call exception_handling(1,'sonam','sonam@gmail.com');
select * from emp_eh;










#Q13. triggers
create table Emp_BIT(
	Name varchar(100),
    Occupation varchar(100),
    Working_date date,
    working_hours int
);
desc emp_bit;

#inserting data into table 
INSERT INTO Emp_BIT VALUES
('Robin', 'Scientist', '2020-10-04', 12),  
('Warner', 'Engineer', '2020-10-04', 10),  
('Peter', 'Actor', '2020-10-04', 13),  
('Marco', 'Doctor', '2020-10-04', 14),  
('Brayden', 'Teacher', '2020-10-04', 12),  
('Antonio', 'Business', '2020-10-04', 11);  

#creating trigger for working_hours
delimiter //
create trigger before_insert
before insert on emp_bit for each row
	begin
		if new.working_hours<0 then set new.working_hours=0;
		end if;
end //

INSERT INTO Emp_BIT VALUES
('rahul', 'student', '2025-10-06', -12);

select * from emp_bit;


    






