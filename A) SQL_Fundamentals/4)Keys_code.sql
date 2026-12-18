use college;

-- main table creation where dept_id is primary key ie it cant be duplicate or null
create table departments(
dept_id INT PRIMARY key,
name VARCHAR(20),
strength INT);

-- this table has primary key as s_is and foreign key as dp_id which can be null and duplicate and it reffrences to or takes reference from 
-- department table's dept_id

create table year1(dp_id INT,
s_name VARCHAR(20),
s_id INT,
PRIMARY KEY(s_id),
FOREIGN KEY(dp_id) references departments(dept_id));

insert into departments values(1,'cse',500),
(2,'bio tech',200),
(3,'aerospace',400);

insert into year1 values(1,'Stuti',24),
(1,'Saiyam',25),
(2,'priya',7);

select * from departments;
select * from year1;



