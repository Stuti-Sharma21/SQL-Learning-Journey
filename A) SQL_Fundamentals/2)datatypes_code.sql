-- here we made two tables nad used most common datatypes from values
-- Create database
CREATE DATABASE office;

-- Select database
USE office;

-- Create employee table
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(20),
    emp_code BIGINT,
    year_of_joining YEAR,
    date_of_payment DATE,
    full_attendance BOOLEAN
);

-- Insert employee record
INSERT INTO employee VALUES (1, 'Stuti', 13456779838, 2006, '2006-05-21', TRUE);
INSERT INTO employee VALUES (2, 'Saiyam', 13456779538, 2002, '2001-05-21', FALSE);
INSERT INTO employee VALUES (3, 'priya', 34579838, 2009, '2002-09-01', TRUE);

-- Display employee records
SELECT * FROM employee;

-- use database
USE college;

-- create another table
CREATE TABLE employee_details(
id int PRIMARY KEY,
age TINYINT,
salary DECIMAL(10,2),
last_login DATETIME,
record_created TIMESTAMP,
is_active BIT(1)
);

-- insert values into table
INSERT INTO employee_details VALUES(1,25,456453.12,'2006-05-21 09:15:00', '2006-08-03 09:30:00',1);
INSERT INTO employee_details VALUES(2,25,456654.12,'2006-05-21 09:15:00', '2006-08-03 09:30:00',0);
INSERT INTO employee_details VALUES(4,25,453456.12,'2006-05-21 09:15:00', '2006-08-03 09:30:00',1);

-- print the table
SELECT * from employee_details;