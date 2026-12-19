# this is the sample space we are making to practice queries
use college;
create table student1(
     rollno INT PRIMARY KEY,
     name VARCHAR(50),
     marks INT NOT NULL,
     grade VARCHAR(1),
     city VARCHAR(20)
     );
     
insert into student1 values(
     101,'ANIL',78,'C','Pune'),
     (102,'BHOOMIKA',98,'A','MUMBAI'),
     (103,'CHETAN',85,'B','MUMBAI'),
     (104,'DHRUV',96,'A','DELHI'),
     (105,'ENAMULE',12,'F','DELHI'),
     (106,'FARAH',82,'B','DELHI');
     
# to select particular column or columns form the table
select name from student1;

select name,city from student1;

# to select all from table
select * from student1;

# to select distinct values from a table
select DISTINCT city FROM student1;