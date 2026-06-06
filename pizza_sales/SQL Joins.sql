use gi;

show tables;

select * from student;

create table result(ID int,Marks int);


insert into result values(101,78),(103,88),(104,85),(105,73);


select * from result;

select S_name,Marks from student;

select S_name,Marks from student join result on student.S_ID=result.ID;


select S_name,Marks from student left join result on student.S_ID=result.ID;


select S_name,Marks from student join result where student.S_ID=result.ID;


select S_name,Marks from student left join result on student.S_ID=result.ID where Marks is null;


create table product(name varchar(20));


insert into product values("Shirt"),("T-shirt"),("Jeans");


create table color(opton varchar(20));


insert into color values("Red"),("Yellow"),("Green");


select name,opton from product join color;


select S_name,Marks from student right join result on student.S_ID=result.ID where Marks is null;


select S_name,Marks from student right join result on student.S_ID=result.ID;

create table GTask(ID int,gtaskPhase char);


load data infile "C:\\Users\\Balwant\\Downloads\\GTask.csv" into table GTask fields terminated by "," enclosed by '"' lines terminated by "\n" ignore 1 rows;


select * from Gtask;


select id,count(phase) from gtask group by id;


select id,count(distinct(phase)) as Phase_Count from gtask group by id;


select gtask.id,phase,phase_count from gtask join ( select id,count(distinct(phase)) as Phase_Count from gtask group by id) as t1 on gtask.id=t1.id;


create table t1 as ( select id,count(distinct(phase)) as Phase_Count from gtask group by id);

select * from t1;


select gtask.id,phase,phase_count from gtask join t1 on gtask.id=t1.id;

