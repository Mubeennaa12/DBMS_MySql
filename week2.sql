use university;

drop table prereq;

create table prereq (
	prereq_idd		varchar(18)
);

alter table prereq rename column prereq_idd to prereq_id;
alter table prereq add course_id varchar(8);
alter table prereq add credits varchar(3);
alter table prereq drop credits;
alter table prereq modify column prereq_id varchar(8);
alter table prereq add primary key (course_id, prereq_id);
alter table prereq add foreign key (course_id) references course (course_id)
		on delete cascade;
alter table prereq add foreign key (prereq_id) references course (course_id);
describe prereq;

