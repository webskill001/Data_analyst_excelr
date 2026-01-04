select * from student;

/*
update

while updating the record safe mode 
should be off becoz its crusial to update records.

sql_safe_updates=1 ... off
sql_safe_updates=0 ... on

*/
set sql_safe_updates=0;
update student set mark=20 where rollno=2;
update student set last_name='ppp',DOA='2025-04-09 00:09:09' where rollno=2;

delete from student where rollno=1;


