use classicmodels;

select * from customers;
select * from employees;

#want data from customer table who belongs to france
select * from customers where country='france';

select customerName, phone, country from customers where country='france';


describe customers; 


#where
select productName, productLine, quantityInStock from products where quantityInStock<100;



#And operator
select * from customers where country='Australia' and state='Victoria';

SELECT 
    *
FROM
    customers
WHERE
    country = 'Australia'
        OR state = 'Victoria';
        
        
        
#or - multiple
#In operator
select * from customers where country in ('USA','Australia','norway');



#not - multiple
#In operator
select * from customers where country not in ('USA','Australia','norway');





-- between-- 
select * from orderdetails where quantityOrdered between 25 and 30;


-- not between-- 
select * from orderdetails where quantityOrdered not between 25 and 30;






/* 
order by:
desc
asc
*/
select * from orderDetails order by quantityOrdered desc;
select * from orderDetails order by quantityOrdered asc;



#multi level sort
select * from orderDetails order by priceEach desc, quantityOrdered desc, orderLineNumber asc;




#distinct
select * from customers;
select distinct country from customers;




#is null/ is not null
select * from customers where state is null;
select * from customers where state is not null;





#limit
select customerName, city, creditLimit from customers order by creditLimit desc limit 5;


/*
offset
it skips 3 rows and count from next row
*/
select customerName, city, creditLimit from customers order by creditLimit desc limit 3,2;




#wildcard
-- underscore-- 
select country from customers where country like '_____';

-- percentage-- 

#different patterns using wildcard
select country from customers where country like 'a%';
select distinct country from customers where country like 'a%' and country like '%a';
select distinct country from customers where country like '%a';
select distinct country from customers where country like '%ra%';
select distinct country from customers where country like '_e%';






#case statement
