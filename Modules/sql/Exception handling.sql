use classicmodels;

/*
handler: types
	1. exit handler --> error occured stop execution
    2. continous handler --> continues after an error no matters.
*/
select * from test;  	#Error Code: 1146. Table 'classicmodels.test' doesn't exist



delimiter //
create procedure exit_handler()
	begin
		declare exit handler for 1146 select 'plz create table 1st, as it does not exists' as manage;
		select * from test;
		select * from employees;
end //

call exit_handler();



delimiter //
create procedure continue_handler()
	begin
		declare continue handler for 1146 select 'plz create table 1st, as it does not exists' as manage;
        select * from test;
		select * from employees;
end //

call continue_handler();


/*
error codes:
	1048 --> for null values
    1062 --> for duplicate records
*/

create table emp_table(
	emp_id int primary key,
    emp_name varchar(100) not null
);

describe emp_table;

select * from emp_table;

delimiter //
create procedure Insert_into_emp_table(in id int, in _name varchar(100))
	begin
		
        declare exit handler for 1062 select 'do not enter duplicate value' message;
        declare exit handler for 1048 select 'do not insert null value' message;
        
        insert into emp_table values(id, _name);
        
        select * from emp_table;
        
end //

call Insert_into_emp_table(1,'vira');
call Insert_into_emp_table(2,'ram');
call Insert_into_emp_table(null,'vira');
call Insert_into_emp_table(1,null);
