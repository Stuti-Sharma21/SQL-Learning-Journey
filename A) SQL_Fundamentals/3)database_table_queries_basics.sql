-- will create database if not already otherwise error
create database school; 

-- it will create database if doesnt exist otherwise no error
create database IF NOT EXISTS school;

-- will give error because doesnt exist 
-- drop database foreign;

-- will not cause error 
DROP DATABASE IF EXISTS f;

-- create table
create table student(id int primary key,name varchar(20), age tinyint not null);

-- insert values into table
INSERT INTO student VALUES(1,'Stuti',20);
INSERT INTO student VALUES(2,'Saiyam',21);

-- display all records
SELECT * FROM student;

-- show all databases
SHOW databases;

-- show tables
SHOW TABLES;

-- drop table (deletes the entire table and its records)
-- DROP TABLE student;

-- drop table only if it exists
-- DROP TABLE IF EXISTS student;

