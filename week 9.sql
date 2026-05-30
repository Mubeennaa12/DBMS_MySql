#1
/*
Define a function that, given the name of a department , returns the count of
the number of instructors in that department 
*/
use university;
DELIMITER //

CREATE FUNCTION dept_count (dept_name VARCHAR(20))
	RETURNS INTEGER
	DETERMINISTIC 
	READS SQL DATA
	BEGIN
	DECLARE d_count INTEGER;
		SELECT COUNT(*) INTO d_count
		FROM instructor
		WHERE instructor.dept_name =  dept_name;
	RETURN d_count;
END//

DELIMITER ;

#2
/*
Listing the user defined functions
*/
SHOW FUNCTION STATUS WHERE db='university';

#3
/*
calling the dept_count function
*/

SELECT dept_count('Physics');

#4
/*
using the dept_count function to find the department names and budget
of all departments having two instructors;
*/
SELECT dept_name, budget
FROM department
WHERE dept_count(dept_name) = 2;

#5
/*
Dropping a function
*/
DROP FUNCTION dept_count;

#6
/*
Table function : E.g Return all instructors in a given department
Table function not supported in MySQL ...so use a stored procedure
*/
DELIMITER //

CREATE PROCEDURE instructor_of (in dept_name_param CHAR(20))
	BEGIN
		SELECT id, name, dept_name, salary 
	 	FROM instructor
	 	WHERE instructor.dept_name = dept_name_param;
	END//

DELIMITER ;

#7
SHOW PROCEDURE STATUS WHERE db='university';

#8
/*
   calling a stored procedure
*/
call instructor_of('Physics');

#9
/*
Dropping a procedure
*/
DROP PROCEDURE instructor_of;

#10
/*
	Refer to page no 39 of Unit_2_c.pdf
	and create a TRIGGER named credits_earned
	using MYSQL syntax.
*/
DELIMITER //
create trigger credits_earned
After update on takes
For each row
begin
If new.grade <> 'F' AND new.grade is not null
AND (old.grade = 'F' or old.grade is null) then
update student set tot_cred = tot_cred + (Select credits from course where course.course_id = new.course_id);
END if;
END;//

DELIMITER ;
/*The above trigger is written to increase credits of a student who has previously failed or 
previoulsy their grade was null
and now their grade got updated in takes table then this trigger updates their total credits in student table
*/

#displaying the triggers
SHOW triggers;

#Inititally this student has 120 credits in total
SELECT * from student where id = 98988;

#He has NULL grade in 'BIO-301' course
select * from takes where id = 98988;

#We are updating the grade
Update takes set grade = 'A' where id = 98988 and course_id = 'BIO-301';

#We can see the change in the student table
#Thw total credits count is 124 now
SELECT * from student where id = 98988;





