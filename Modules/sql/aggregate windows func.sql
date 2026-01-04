use classicmodels;


#1 Aggregate windows functions
select 
	*,
    sum(sale_amount) over(partition by department)
from sales_data;

#cummulative sum by sales_date
select 
	*,
    sum(sale_amount) over(partition by department order by sale_date asc)
from sales_data;

/*
order by:
	asc
	desc
    
    
frame clause:
	current row
	rows between
	preceding - ahead
	following - behind
	unbounded
*/
select 
	*,
	sum(sale_amount) over(partition by department order by sale_date asc rows between current row and 2 following) _sum
from sales_data;




