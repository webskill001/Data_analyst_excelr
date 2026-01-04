use classicmodels;

/*
3. values windows functions:
	row_number() --> assign unique row number to each row 
    rank()		 --> assign rank to each but when record repeated it skips those values how much time it repeated
    dense_rank()
    percent_rank()
    ntile()		 --> use to divide into 'n' number of group. 'n' is user define.
*/

select * from sales_data;

select 
	*,
    row_number() over(partition by department order by sale_amount desc) row_num,
    rank() over(partition by department order by sale_amount desc) _rank,
    dense_rank() over(partition by department order by sale_amount desc) _dense_rank,
    percent_rank() over(partition by department order by sale_amount desc) _percent_rank,
    ntile(4) over(order by sale_amount desc) _ntile_segement
from sales_data;



/*
eg 1:
	running average sale per department.
    Use smooth sales trend with a moving 3 days windows per department.
*/
select 
	emp_name,
    department,
    sale_amount,
    sale_date,
    round(avg(sale_amount) over(partition by department order by sale_date asc 
		rows between 2 preceding and current row),2) + 'K'
from sales_data;


/*
eg2:
	diff between employee sale and avg deparment.
    use - identify who is underperforming or overperforming.
*/

select 
	*,
    round(avg(sale_amount) over(partition by department),2) avg_sale,
    round(sale_amount-avg(sale_amount) over(partition by department),2) diff_sale_and_avg
from sales_data;



/*
	Growth% = (current_year_sale - previous_year_sale)/
						previous_year_sale
*/
select 
	*,
    lag(sale_amount) over(partition by department order by sale_date) pre_sale_amt,
    concat(round((sale_amount-lag(sale_amount) over(partition by department order by sale_date))/
				lag(sale_amount) over(partition by department order by sale_date)*100,2), '%') Growth_percent
    
from sales_data;

/*
	top 2 seller per department.
	Use: incentive, bonus and internal leaderboards.
    
    
    With --> clause used to create temporary table without store in database.
*/

with ranked as(
	select *,
			dense_rank() over(partition by department order by sale_amount desc) rn
	from sales_data
)
select * from ranked where rn<=2;