use gi;

select * from student;

select * from student where S_Name like "S%";

select * from student where S_Name like "%i";

select * from student where S_Name like "_r%";

select * from student where S_Name like "%s_";

select * from student;

select * from student where S_Name like "s%";

select * from student where S_Name like "%s";

select * from student where S_Name like "%i";

select * from student where S_Name like "_s%";

select * from student where S_Name like "_u%";

select * from student where S_Name like "__n%";

create database global;

use global;

create table emp (id int,name varchar(50),salary int , dept_id int);

insert into emp values (1,'Naveen',51000,101),
( 2,'Pooja',50000,101),(4,'Akshita',44000,101),
(6,'Ram',50500,104),(6,'Ram',50500,104),
( 7,'Ram',483849,104),(108,'Piyush',599947,101);

select * from emp;

select sum(salary) from emp;

select dept_id,sum(salary) from emp group by dept_id;

select name from emp;
 
select name from emp group by name;

select name from emp group by name order by name desc;

 create user 'sunil'@'localhost' identified by '1234';

 show databases;

GRANT SELECT, UPDATE ON gi.student TO 'sunil'@'localhost';

revoke select,update on gi.student from 'sunil'@'localhost';








