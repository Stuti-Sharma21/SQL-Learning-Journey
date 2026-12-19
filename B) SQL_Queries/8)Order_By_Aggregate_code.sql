use college;

# ORDER BY CLAUSE
select * from student1 order by city ASC;
select * from student1 order by city desc;
select * from student1 order by marks desc;
select * from student1 order by city,marks desc;
select * from student1 order by marks,city desc;

SELECT * FROM student1
ORDER BY marks ASC, city DESC;

SELECT * FROM student1
ORDER BY city ASC, marks DESC;


# AGGREGATE FN

#count
Select count(rollno) from student1;

#min
Select min(marks) from student1;

#max
Select max(marks) from student1;

#avg
Select avg(marks) from student1;