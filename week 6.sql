/*Queries on join expressions and views
  Note : Write description for each query/set of queries
*/
use university;

#1
create table course_j 
	(course_id varchar(8), 
	 title varchar(50), 
	 dept_name varchar(20),
	 credits numeric(2,0) check (credits > 0),
	 primary key (course_id)
	);

#2
create table prereq_j 
	(course_id varchar(8), 
	 prereq_id varchar(8), 
	 primary key (course_id, prereq_id) 
	);
	
#3
insert into course_j values ('BIO-301', 'Genetics', 'Biology', '4');
insert into course_j values ('CS-190', 'Game Design', 'Comp. Sci.', '4');
insert into course_j values ('CS-315', 'Robotics', 'Comp. Sci.', '3');

#4
insert into prereq_j values ('BIO-301', 'BIO-101');
insert into prereq_j values ('CS-190', 'CS-101');
insert into prereq_j values ('CS-347', 'CS-101');

#5 
select * from course_j; 
select * from prereq_j;

#6 [following set of queries will give the same output, hence write the output only once]
select * 
from course_j, prereq_j;

select * 
from course_j cross join prereq_j; 

select * 
from course_j join prereq_j; 

select * 
from course_j inner join prereq_j; 


#7 
select * 
from course_j, prereq_j 
where course_j.course_id = prereq_j.course_id;

#8 [following set of queries will give the same output, hence write the output only once]
select course_j.course_id, title, dept_name, credits, prereq_id 
from course_j, prereq_j 
where course_j.course_id = prereq_j.course_id; 

select * 
from course_j natural join prereq_j;

select * 
from course_j natural inner join prereq_j;

#9
select * 
from course_j left outer join prereq_j 
on course_j.course_id = prereq_j.course_id;

#10 
select * 
from course_j natural left outer join prereq_j;

#11
select * 
from course_j right outer join prereq_j 
on course_j.course_id = prereq_j.course_id;

#12 [following set of queries will give the same output, hence write the output only once]
select * 
from course_j natural right outer join prereq_j;

select * 
from prereq_j natural left outer join course_j;

#13
select * 
from course_j left outer join prereq_j 
on course_j.course_id = prereq_j.course_id 
UNION 
select * 
from course_j right outer join prereq_j 
on course_j.course_id = prereq_j.course_id;

#14
select course_id, title, dept_name, credits, prereq_id 
from course_j natural left join prereq_j 
UNION 
select course_id, title, dept_name, credits, prereq_id 
from course_j natural right join prereq_j;

#15
create view faculty as 
select ID, name, dept_name 
from instructor;

#16
select *
from faculty 
where dept_name = 'Physics';

#17
create view music_faculty as 
select * 
from faculty 
where dept_name = 'Music';

#18
select * 
from music_faculty;

#19
insert into music_faculty values ('30765', 'Green', 'Music');

#20
select * from instructor;
