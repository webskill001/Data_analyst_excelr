use first_db;


create table emp(

	id int not null,
    name varchar(50) 

);


select * from emp;

insert into emp values(1,'somesh'),(2,'nitin');
insert into emp values(3,'Ishwar');

#off auto commit from. Query -> Auto-commit Transaction.
insert into emp values(4,'Babita');
commit;         					#make the record as permanant.


rollback;






#savepoint - checkpoint

insert into emp values(5,'Yash');
savepoint sp1;

insert into emp values(6,'pornima');
savepoint sp2;

set sql_safe_updates=0;
update emp set name='Patil' where id=2;
savepoint sp3;


rollback to sp1;
select * from emp;

rollback to sp3;
