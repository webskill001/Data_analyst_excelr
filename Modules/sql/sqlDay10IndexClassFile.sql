use classicmodels;

-- SQL CREATE INDEX Statement
-- The CREATE INDEX statement is used to create indexes in tables.

-- Indexes are used to retrieve data from the database more quickly than otherwise. 
-- The users cannot see the indexes, they are just used to speed up searches/queries.

-- Note: Updating a table with indexes takes more time than updating a table without (because the indexes also need an update). 
-- So, only create indexes on columns that will be frequently searched against.

create table emp(
emp_id int ,
emp_name varchar(50),
emp_sal int,
emp_dept varchar(50)
);

insert into emp values
(101,"Monika",40000,"HR"),
(102,"Riddhi",40000,"HR"),
(103,"Chinmay",40000,"Development"),
(104,"Shoeb",41000,"Development"),
(105,"Aiyaz",41000,"Developement"),
(106,"Sujata",41000,"HR"),
(107,"Rimsha",42000,"Development"),
(108,"Swati",42000,"Development"),
(109,"Dixita",42000,"Accounts"),
(110,"Sushil",42000,"Accounts");

describe emp;


select * from emp;

select * from emp where emp_dept='HR';

/*
for time consumption we can use Index
Index types:
	1. clustered index
    2. Non-clustered index: types -->
		single
        composite
        unique

*/
Explain select * from emp where emp_dept='HR';

#1: single index
create index my_index on emp(emp_dept);

#2: composite index -> for multiple columns
create index composite_index on emp(emp_id,emp_dept);

#3: unique index -> used when their is one of the field in table where no repeatation in data.
create unique index unique_index on emp(emp_id);




#to show indexes in requied table
show index from emp;



drop index my_index on emp;


#
create table emp1(

	emp_id int primary key,
    emp_name varchar(100),
    emp_dept varchar(50)

);

show index from emp1;




