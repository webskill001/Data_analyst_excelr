use classicmodels;

select * from orderdetails;

select 
	quantityOrdered,
    case 
		when quantityOrdered<30 then 'Low'		#it will create new column as status
        when quantityOrdered>30 then 'high'
        else 'Mid'
	end as 'status'
from 
	orderdetails;
    
    
select customerNumber,
		creditLimit,
        case 
			when creditLimit<25000 then "Low"
            when creditLimit>100000 then "High"
            else "Medium"
		end as customer_type
from
	customers
order by 
	creditLimit desc;
    
    
    
#alias
select customerNumber c_no,
		customerName c_name,
        creditLimit c_limit
from customers c;

select customerNumber as c_no,      #using as operator
		customerName as c_name,
        creditLimit as c_limit
from customers as c;
            