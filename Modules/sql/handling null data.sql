select 
	customerNumber,
    customerName,
    state,
    isnull(state) isStateNull,
    ifnull(state, "None") ifStateNull
from 
	customers;
    
    
    
select coalesce(null,null,null,'a',null,null) coalesce;		#coalesce returns 1st not null value