use college;

create table cse( dept_id INT ,
      student_id INT PRIMARY KEY,
      course_number INT NOT NULL,
      course_name VARCHAR(20) default 'data structure',
	  age INT,
      hobbie VARCHAR(50) UNIQUE,
      #adding constraint after declaring the column
      constraint age_check check(age>=18),
      FOREIGN KEY(dept_id) references departments(dept_id)
      );

# default for course name will only work if no value is added from user on there own
insert into cse values(2,20,6,'ML ops',29,'skydiving');

# one way to access default constraint is to use the keyword defalut while taking input
insert into cse values(1,23,5,DEFAULT,18,'painting');

# another way to to mention all columns accept the one u want default for and not put in andy input for it
insert into cse (dept_id,student_id,course_number,age,hobbie) values(1,21,5,20,'bowling');

select * from cse;
