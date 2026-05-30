#Queries to retrieve and change data : select, insert, update and delete
#Queries using operators 
use university;

# 1
delete from instructor 
where name = 'Wu';

# 2
insert into instructor (ID, name, dept_name) 
values(12121, 'Wu', 'Finance');

# 3
select name  
from instructor 
where salary is null;

# 4
select name  
from instructor 
where salary is not null;

# 5
update instructor set salary = 90000 where id=12121;
 
# 6
select distinct dept_name 
from instructor;

# 7
select all dept_name
from instructor;

# 8
select distinct T.name 
from instructor as T, instructor as S 
where T.salary > S.salary and S.dept_name = 'Comp. Sci.';

# 9
select ID, name, salary/12 as monthly_salary 
from instructor;

# 10
select name 
from instructor 
where dept_name = 'Comp. Sci.' 
and salary > 80000;

# 11
select name, course_id 
from instructor, teaches 
where instructor.ID = teaches.ID 
and instructor.dept_name = 'Art';

# 12
select building 
from department 
where building like 'Pa%';

# 13
select name 
from instructor 
where name like '__';

# 14
set sql_mode='PIPES_AS_CONCAT';

# 15
select S.name || ' is advised by ' || I.name 
from student as S ,instructor as I, advisor as A 
where S.ID=A.s_ID and I.ID=A.i_ID;

# 16
select name, salary 
from instructor 
where salary between 90000 and 100000;

# 17
select student.name as student, instructor.name  as instructor 
from instructor, student, advisor 
where(student.ID, instructor.ID) = (advisor.s_ID, advisor.i_ID);

# 18
(select course_id 
	from section 
	where semester = 'Fall' and year = 2017)
UNION
(select course_id 
	from section 
	where semester = 'Spring' and year = 2018);

# 19
(select course_id 
	from section 
	where semester = 'Fall' and year = 2017)
INTERSECT
(select course_id 
	from section 
	where semester = 'Spring' and year = 2018);

# 20
(select course_id 
	from section 
	where semester = 'Fall' and year = 2017)
except
(select course_id 
	from section 
	where semester = 'Spring' and year = 2018);

