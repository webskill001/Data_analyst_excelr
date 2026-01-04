create table authors(
	book_id int auto_increment primary key,
    author_name varchar(100)
);

insert into authors values('sumit'),('chouhan');

select * from authors;