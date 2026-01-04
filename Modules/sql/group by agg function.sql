select 
	country,
    round(avg(creditLimit),2) avg_creditlimit,      #round is used to control decimal places
    round(sum(creditLimit),2) sum_creditlimit,
    round(min(creditLimit),2) min_creditlimit,
    round(max(creditLimit),2) max_creditlimit
from customers
group by
	country
order by 
	avg(creditLimit) desc
limit 5;




/*
Group by multiple level.
Having is always used with group by.
Else normally we used where clause
eg: select * from customers where country='India';
*/
select 
	country,
    ifnull(state,'no data') state,
    round(avg(creditlimit),2) avg_creditlimit
from 
	customers
group by
	country,
    state
having 
	avg(creditlimit)>100000
order by
	country asc;
    
 
    
    
# functions - year, month, monthname, day
select
	paymentDate,
    year(paymentDate) year,
    monthname(paymentDate) monthname,
    day(paymentDate) day
from payments;




#assigment que
select
    year(paymentDate) _year,
    monthname(paymentDate) _monthname,
    round(amount,2) _amount
from payments
	group by
		_year,
		_monthname,
        month(paymentDate),
        amount
order by 
	_year,
    month(paymentDate),
    amount;
    
    
    
#count function counts only non blank values
select 
	count(state) count_state,
    count(*) count_table
from customers;

select 
	count(*)
from orderDetails;