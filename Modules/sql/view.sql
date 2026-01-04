use classicmodels;

select * from customers;
select * from orders;

/*
views:
	it is used for data security.
    
In IT company - senario
	Their employee gives access according to their role.
    like: project manager
		HR
        Manager
	for "Data security"


*/

select * from all_customer_detail_view;


# for data security and customer cannot see query for view.
create view all_customer_detail_view as 
	select c.customerNumber,
		c.customerName,
        c.phone,
        c.creditlimit,
        o.status
	from customers c
    inner join 
		orders o
	on c.customerNumber=o.customerNumber;
    
    
    
#practice que
select * from offices;
select * from employees;

drop view territory_status;
create view territory_status as
	select 
		territory,
		count(e.employeeNumber) emp_no
	from offices o
	inner join
		employees e
	on o.officeCode=e.officeCode
	group by 
		territory;
        
select * from territory_status;
    
    
    
    
    
    
    
    