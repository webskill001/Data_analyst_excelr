use first_db;


create table employee(

	emp_id int not null unique,
    emp_name varchar(100) not null,
    age int not null check(age>=18),
    email varchar(100) not null unique,
    hire_date date,
    gender varchar(50) default 'No mentioned'

);

desc employee;
select * from employee;

#record inserted
insert into employee values(1,'sumit',20,'sumit@gmail.com', '2025-10-20','Male');

#duplicate entry for roll no. not allowed -error
insert into employee values(1,'sumit',20,'sumit@gmail.com', '2025-10-20','Male');

#duplicate entry for email not allowed -error
insert into employee values(2,'sumit',20,'sumit@gmail.com', '2025-10-20','Male');

#inserted
insert into employee values(2,'yashu',20,'yashu@gmail.com', '2025-10-22','Female');

#inserted but gender is not mentioned so by default takes 'Not mentioned'
insert into employee(emp_id,emp_name,age,email,hire_date) values(3,'harshu',21,'harshu','2025-4-10');








#primary key and forign key
create table authors(
author_id int primary key auto_increment,
author_name varchar(200) not null

);

desc authors;

insert into authors(author_name) values
	('stephan'),
    ('john'),
    ('johnson');
    
select * from authors;


create table books(
	book_id int primary key auto_increment,
    book_name varchar(100) not null,
    author_id int not null,
    foreign key (author_id) references authors(author_id)
    on delete cascade
    on update cascade
    
);

desc books;

select * from books;

insert into books(book_name,author_id) values('book title 1', 1);
insert into books(book_name,author_id) values('book title 3', 3);



update authors set author_id=24 where author_id=3;

delete from authors where author_id=2;