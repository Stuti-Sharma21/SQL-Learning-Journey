use college;

# where clause
select * from student1 where city='pune';

# where clause with and
select * from student1 where city='mumbai' AND marks>80;

	## Arithment operator on where clause
	## arithmetic operators are (+,-,*,/,%)
      select * from student1 where marks+20 > 90;
      select * from student1 where marks%2 != 0;

	## logical operator on where clause
       ## AND
            select * from student1 where city='mumbai' AND marks>80;

       ## OR
            select * from student1 where city='mumbai' OR marks>80;

       ## NOT
			select * from student1 where city='mumbai' OR marks>80;

       ## BETWEEN
			select * from student1 where marks between 80 AND 90;

	   ## IN
			select * from student1 where city IN('PUNE','MUMBAI');

       ## NOT
            select * from student1 where city NOT IN('PUNE','MUMBAI');
            
# LIMIT CLAUSE with select
select * from student1 LIMIT 3;
  
    # LIMIT CLAUSE with WHERE
	select * from student1 WHERE marks>75 LIMIT 3;