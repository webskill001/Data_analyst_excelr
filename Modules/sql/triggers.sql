use classicmodels;

/*
Trigger: types
	1. before
    2. after
*/

create table emp_trigger(
	id int primary key,
    name varchar(50),
    working_hrs int
);




#insert trigger
delimiter //
create trigger Working_hrs_trigger 
before insert 
on emp_trigger for each row
	begin
		if new.working_hrs<0 then set new.working_hrs=0;
		end if;
end //


select * from emp_trigger;

insert into emp_trigger values(1,'raju',4);
insert into emp_trigger values(2,'ravi',-2);

show triggers;




#after trigger
create table log_table(message varchar(200));

select * from emp_trigger;

delimiter //
create trigger after_trigger 
after insert 
on emp_trigger for each row
	begin
		insert into log_table 
        values(concat('Recorded inserted for ', new.name));
end //

insert into emp_trigger values(3,'ravi',-45);
insert into emp_trigger values(4,'sonam',5);

select * from emp_trigger;
select * from log_table;






#before update

select * from emp_trigger;

delimiter // 
create trigger before_update 
before update on emp_trigger for each row
	begin
		if new.working_hrs > 3*old.working_hrs then signal sqlstate '45000'
		set message_text = 'Error-new working hrs cannot be more than 3 times old one';
		end if;
end //


update emp_trigger set working_hrs=4 where id=2;