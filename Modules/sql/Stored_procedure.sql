use classicmodels;

select * from customers where country='USA';

delimiter //
create procedure get_usa_data()
begin
	select * from customers where country='USA';
end //


call get_usa_data();



select distinct country from customers;


#taking user input
delimiter //
create procedure get_country_data(in country_name varchar(50))
begin
	select * from customers where country=country_name;
end //

call get_country_data('Spain');
call get_country_data('Poland');





delimiter //
create procedure get3countrydata(in c1 varchar(50), in c2 varchar(50), in c3 varchar(50))
begin
	select * from customers where country in (c1,c2,c3);
end //

call get3countrydata('Spain','Poland','USA');
call get3countrydata('Spain',null,null);




select * from orders;
select distinct status from orders;
/*
Shipped
Resolved
Cancelled
On Hold
Disputed
In Process
*/

delimiter //
create procedure get_order_status(in s varchar(50))
	begin
	select 
		year(orderDate) _year,
		count(orderNumber) Total_orders
	from 
		orders
	where 
		status = s
	group by
		year(orderDate); 
end //

call get_order_status('Shipped');
call get_order_status('Cancelled');

/*

*/
select * from customers;
select * from payments;


delimiter //
create procedure get_country_payment(in y int, in _country varchar(50))
	begin
	select 
		year(p.paymentDate) _Year,
        c.country Country,
        concat(round(sum(p.amount)/1000),'K') Total_amount
	from customers c
    inner join payments p
    on c.customerNumber = p.customerNumber
    where 
		year(p.paymentDate) = y and
        c.country = _country
	group by
		year(p.paymentDate),
        c.country;
end //

call get_country_payment(2003,'USA');






#output variable
select * from products;
select distinct productLine from products;



delimiter //
create procedure get_productLine_qty_out(in pl varchar(100),out store_qty varchar(100) )
	begin
    select	
		concat(round(sum(quantityInStock)/1000,2),'K') into store_qty
	from products
    group by
		productLine
	having
		productLine = pl;
end //


call get_productLine_qty_out('Ships', @store_qty_on);
select @store_qty_on;

