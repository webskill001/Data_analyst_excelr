create database first_db;


#selecting database
use first_db;


#create table
CREATE TABLE student (
    rollno INT,
    fname VARCHAR(100),
    lname VARCHAR(100),
    city VARCHAR(50),
    module CHAR(50),
    DOA DATE,
    mark INT
);

#inserting records in table
insert into student values(1,'amit','kumar','pune','tableau','2025-1-8',80);


#some values are missing
insert into student(rollno, fname, module) values(2,'ashish','excel');


#multiple records
insert into student values(3,'p','q','mumbai','s','2025-4-5',90),
							(4,'p','q','mumbai','e','2025-4-6',100);


#describe table
describe student;
desc student;

select * from student where rollno=1 and module='tableau';



#display records from table
select * from student;