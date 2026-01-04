select
	upper(customerName) _upper,
    lower(customerName) _lower,
    left(customername,3) _left,
    right(customerName,3) _right,
    substr(customerName,3,7) _substr
    
from customers;


select * from student;

select 
	*,
    concat(fname,' ', lname) full_name,
    length(fname) len_of_fname
from
	student;
    
    
select 
	ltrim('      hi') ltrim,
    rtrim('hi      ') rtrim,
    trim('   hi ') trim,
    length(ltrim('      hi')) len_of_ltrim;
    
    
select 
	trim('a' from 'aaaahelloaa') trim_a;
    
    
select 
	fname,
    replace(fname,'s','R') fname_replace
from
	student;
    
    
select 
	fname,
    locate('m',fname) location_of_m_fname
from student;