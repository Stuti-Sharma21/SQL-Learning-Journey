CREATE DATABASE temp1;      #create datatbase
create database temp2; 
create database college;
drop database temp1;        #delete database
drop database temp2; 

USE college;                #create table columns
create table student( 
  id INT PRIMARY KEY,
  name VARCHAR(20),
  age INT NOT NULL
  ); 
  
INSERT INTO student VALUES(1,"Stuti",20);    #insert value into table
INSERT INTO student VALUES(2,"Saiyam",19);
INSERT INTO student VALUES(3,"Sam",10);

SELECT * from student;                        #print table
