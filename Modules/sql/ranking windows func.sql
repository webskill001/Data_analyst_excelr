/*
2. Ranking windows functions
lag()
lead()
first_value()
last_value()
nth_value()
*/

select * from sales_data;

select 
	*,
    lag(sale_amount) over() _lag
from sales_data;

select 
	*,
    first_value(sale_amount) over() _first_value
from sales_data;



select 
	*,
    lead(sale_amount) over(partition by department order by sale_date asc),
    lag(sale_amount) over(partition by department order by sale_date asc)
from sales_data;

select 
	*,
    first_value(sale_amount) over(partition by department order by sale_date asc rows between unbounded preceding and unbounded following) _first_value,
    last_value(sale_amount) over(partition by department order by sale_date asc rows between unbounded preceding and unbounded following) _last_value
from sales_data;



 