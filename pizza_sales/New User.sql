 show databases;

 use gi;

select * from student;

set sql_safe_updates = 0;

 update student set S_Name="Ishika" where S_ID=106;

 select * from student;

 delete from student where S_ID=106;