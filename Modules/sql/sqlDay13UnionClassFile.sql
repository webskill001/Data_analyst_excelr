use joins;

CREATE TABLE table1 (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE table2 (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO table1 (id, name) VALUES
(1, 'John'),
(2, 'Jane'),
(3, 'Michael');

INSERT INTO table2 (id, name) VALUES
(2, 'Jane'),
(3, 'Michael'),
(4, 'Emily');

select * from table1;
select * from table2;

/*
union and union all

union: returns unique records from both the tables
union all: return all records from both the tables. don't care repeatation. 

*/

select * from table1
union
select * from table2;

select * from table1
union all
select * from table2;



/*
union and union all

union: returns unique records from both the tables
union all: return all records from both the tables. don't care repeatation. 

Full join is not present in sql but we can achive using union=left+right(join)
*/


    
select 
	*
from students s
left join grades g
on 
	s.student_id=g.student_id
union
select 
	*
from students s
right join grades g
on 
	s.student_id=g.student_id;

