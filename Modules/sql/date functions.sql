select 
	curdate() curdate,
	current_date() current_date_,
    now() now,
    current_timestamp() current_timestamp_,
    current_time() current_time_;
    



select * from orders;


select 
	orderDate,
    shippedDate,
    datediff(shippedDate, orderDate) date_diff,
    date_add(orderDate, interval 1 month) date_add_month,
    date_add(orderDate, interval 5 day) date_add_day,
    date_sub(orderDate, interval 2 day) date_sub_day
from orders;
    
    
    
select 
	curdate() curr_date,
	day(curdate()) curr_day,
    month(curdate()) curr_month,
    year(curdate()) curr_year,
    monthname(curdate()) curr_monthname,
    dayname(curdate()) curr_dayname;
    
    
select 
	orderDate,
	extract(year from orderDate),
    extract(day from orderDate)
from orders;







-- 7. DATE_FORMAT()
-- Formats a date according to a specified format.
-- Commonly Used Date Format Specifiers
-- %Y - Four-digit year (e.g., 2024)
-- %y - Two-digit year (e.g., 24)
-- %m - Month, numeric (01 to 12)
-- %c - Month, numeric without leading zeros (1 to 12)
-- %M - Month name (January to December)
-- %b - Abbreviated month name (Jan to Dec)
-- %d - Day of the month, two digits (01 to 31)
-- %e - Day of the month, numeric without leading zeros (1 to 31)
-- %j - Day of the year (001 to 366)
-- %H - Hour (00 to 23)
-- %h - Hour (01 to 12)
-- %i - Minutes (00 to 59)
-- %s - Seconds (00 to 59)
-- %a - AM or PM
-- %W - Weekday name (Sunday to Saturday)
-- %w - Day of the week (0=Sunday to 6=Saturday)
-- %D - Day of the month with English suffix (1st, 2nd, 3rd, ...)
-- %U - Week (00 to 53) where Sunday is the first day of the week
-- %u - Week (00 to 53) where Monday is the first day of the week
-- %X - Year for the week where Sunday is the first day of the week
-- %x - Year for the week where Monday is the first day of the week

SELECT DATE_FORMAT(NOW(), '%W, %M %d, %Y') FormattedDate;