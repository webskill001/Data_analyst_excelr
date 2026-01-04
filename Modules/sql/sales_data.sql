-- Step 1: Create Table
CREATE TABLE sales_data (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    sale_amount DECIMAL(10, 2),
    sale_date DATE
);

-- Step 2: Insert 20 Records
INSERT INTO sales_data (emp_id, emp_name, department, sale_amount, sale_date) VALUES
(1,  'Alice',    'Electronics', 1000, '2024-01-01'),
(2,  'Bob',      'Electronics', 1500, '2024-01-02'),
(3,  'Charlie',  'Clothing',    800,  '2024-01-01'),
(4,  'David',    'Clothing',    1200, '2024-01-03'),
(5,  'Eva',      'Electronics', 1700, '2024-01-03'),
(6,  'Frank',    'Clothing',    1300, '2024-01-04'),
(7,  'Grace',    'Electronics', 1100, '2024-01-05'),
(8,  'Helen',    'Clothing',    1200, '2024-01-05'), -- Duplicate amount with David
(9,  'Ian',      'Electronics', 1500, '2024-01-06'), -- Duplicate with Bob
(10, 'Judy',     'Clothing',    1300, '2024-01-06'), -- Duplicate with Frank
(11, 'Kevin',    'Electronics', 1700, '2024-01-07'), -- Duplicate with Eva
(12, 'Laura',    'Clothing',    800,  '2024-01-07'), -- Duplicate with Charlie
(13, 'Mark',     'Electronics', 1100, '2024-01-08'), -- Duplicate with Grace
(14, 'Nina',     'Clothing',    950,  '2024-01-08'),
(15, 'Oscar',    'Clothing',    1400, '2024-01-09'),
(16, 'Pam',      'Electronics', 1400, '2024-01-09'),
(17, 'Quinn',    'Electronics', 1500, '2024-01-10'), -- 3rd person with 1500
(18, 'Raj',      'Clothing',    1200, '2024-01-10'), -- 3rd person with 1200
(19, 'Sara',     'Electronics', 1700, '2024-01-11'), -- 3rd person with 1700
(20, 'Tom',      'Clothing',    800,  '2024-01-11'); -- 3rd person with 800


select * from sales_data;