use joins;

CREATE TABLE colors (
    color_id INT PRIMARY KEY,
    color_name VARCHAR(50)
);

CREATE TABLE sizes (
    size_id INT PRIMARY KEY,
    size_name VARCHAR(10)
);

INSERT INTO colors (color_id, color_name) VALUES
    (1, 'Red'),
    (2, 'Green'),
    (3, 'Blue');

INSERT INTO sizes (size_id, size_name) VALUES
    (1, 'Small'),
    (2, 'Medium'),
    (3, 'Large');


/*
cross join:
	returns all the possibilities from both the tables

*/
    
select 
	s.size_name,
    c.color_name
from 
	colors c
cross join
	sizes s;