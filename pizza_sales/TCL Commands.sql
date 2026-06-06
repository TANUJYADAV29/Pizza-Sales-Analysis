
use gi;

select * from student;

set autocommit=0;

insert into student values(107,"Mohit","GIT","M"),(108,"Krishan","GIT","M");

select * from student;

commit;

 rollback;

select * from student;

 insert into student values(109,"Nikhil","GIT","M"),(110,"Harsh","CPU","M");

savepoint s1;

insert into student values(109,"Nikhil","GIT","M"),(110,"Harsh","CPU","M");

select * from student;

rollback;

select * from student;

insert into student values(109,"Nikhil","GIT","M"),(110,"Harsh","CPU","M");

savepoint s1;

insert into student values(109,"Nikhil","GIT","M"),(110,"Harsh","CPU","M");

rollback to s1;

 select * from student;

