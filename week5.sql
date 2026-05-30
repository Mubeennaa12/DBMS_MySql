/*Queries using group by, order by and having clause
  Queries using built in functions like aggregate functions,
  string functions and miscillenious.
*/
use university;

# 1
select distinct name 
from instructor 
order by name;

# 2
select name, salary 
from instructor 
order by salary desc;

#3
select dept_name,name 
from instructor 
order by dept_name, name;

#Aggregate functions

#4
select avg(salary) 
from instructor 
where dept_name='Comp. Sci.';

#5
select count(distinct ID) 
from teaches 
where semester='Spring' and year=2018;

#6
select count(*) 
from course;

#7
select dept_name, avg(salary) as avg_salary 
from instructor 
group by dept_name;

#8
select dept_name, sum(salary) as sum_sal 
from instructor 
group by dept_name;

#9
select dept_name, avg(salary) as avg_salary 
from instructor 
group by dept_name 
having avg(salary) > 42000;

#10
select max(salary) as max_sal 
from instructor;
 
#11
select min(salary) as max_sal 
from instructor;
 
#12
select name, salary 
from instructor 
where salary > 
			(select avg(department.budget) 
			 from department);

#13
select name 
from  instructor 
where salary = 
	(select max(salary) 
	 from instructor 
	 where id in (
					(select id from instructor)
					except 
					(select id from teaches)
				)
	) ;

#14
select distinct course_id 
from section 
where semester =  'Fall' and year = 2017 and 
	  course_id in (select course_id 
					from section 
					where semester = 'Spring' and year=2018);

#15
select distinct name 
from instructor 
where name not in ('Mozart', 'Einstein');

#16
select count(distinct ID) 
from takes 
where(course_id, sec_id, semester, year) in 
				(select course_id, sec_id, semester, year 
				 from teaches 
				 where teaches.ID=10101);
#17
select name 
from instructor 
where salary > some(select salary 
					from instructor 
					where dept_name='Biology');

#18
select name, salary 
from instructor 
where salary > all (select salary 
					from instructor 
					where dept_name='Biology');
#19			
/* exists : an SQL feature for testing whether a subquery 
	has any tuple in its result.
*/
	
select course_id 
from section as S 
where semester = 'Fall' and year = 2017 and 
	  exists (select * 
			  from section as T 
			  where semester ='Spring' and year=2018 
					and S.course_id = T.course_id);
					
/* not exists : checking for non existence of tuples in a subquery
*/
#20
/*select all course ids which are taught in fall 2017 
#but are not taught in spring 2018 (i.e the courses do not exist
in the result of subquery)
*/
select course_id 
from section as S 
where semester = 'Fall' and year = 2017 and 
	  not exists (select * 
			      from section as T 
					where semester='Spring' and year=2018 
						and S.course_id = T.course_id);

#clearing mysql command line
#  \! cls or system cls


