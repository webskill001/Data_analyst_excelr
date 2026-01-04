select * from student;

-- to see descripition-- 
desc student;


#adding new columns
alter table student
add column dob date,
add column gender varchar(50);

alter table student
add column mname varchar(100) after fname;

#adding new column at the 1st
alter table student
add column fullname varchar(100) first;





#alter-delete command
alter table student
drop column fullname,
drop column mname,
drop column gender;


#alter-rename
alter table student
rename column fname to first_name,
drop column dob,
rename column lname to last_name;

#alter-modify
alter table student
modify column DOA datetime;
desc student;


#copy of table
create table student_copy as select * from student;
select * from student_copy;


#rename table
rename table student_copy to student1;
select * from student1;


#truncate - used to empty the table but table structure remains.
truncate table student1;

#drop- deleting table
drop table student1;


