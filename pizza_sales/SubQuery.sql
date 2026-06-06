use gi;
drop table employee;
create table employee(emp_id int primary key,Emp_Name VARCHAR(20) not null,Dept varchar(20),Salary int,DOJ date);

desc employee;

insert into employee values(101,"Kashish","IT",40000,20250812);

insert into employee values(101,"Sunil","IT",40000,20250712);

insert into employee values("","Sunil","IT",40000,20250712);

select * from employee;


insert into employee values("","Sunil","IT",40000,20250712);

insert into employee values("102","","IT",40000,20250712);

select * from employee;

insert into employee values("103","Suman","",50000,20250412);

select * from employee;


insert into employee(emp_id,Emp_Name,Salary,DOJ) values("104","Tanuj",30000,20250112);


select * from employee;

insert into employee(emp_id,Dept,Salary,DOJ) values("105","DA",60000,20240112);

select * from employee;


drop table department;


create table Department(Dept_id int primary key,Dept varchar(20) not null);


create table Employee(Emp_ID int Primary key,Emp_Name varchar(20),Dept_ID int,Salary int,DOJ date,foreign key (Dept_ID) references Department(Dept_id));


desc employee;

desc department;

insert into Department values(1001,"IT"),(1002,"DA"),(1003,"Admin"),(1004,"HR");

insert into Employee values(101,"Sunil",1004,40000,20250505);

insert into Employee values(101,"Sunil",1005,40000,20250505);

insert into Employee values(102,"Sunil",1005,40000,20250505);

insert into Employee values(102,"Sudhir",1001,40000,20250501);


insert into Employee values(103,"Suman",1002,30000,20250201);


insert into Employee values(104,"Srishti",1003,80000,20240201);

select * from employee;


select * from department;


delete from department;

select Emp_Name,Salary,Dept from employee e join Department d on e.Dept_ID=d.dept_id;


select * from employee;

select * from employee where salary=max(salary);

select max(salary) from employee;


select * from employee where salary=(select max(salary) from employee);


select max(salary) from employee where salary<(select max(salary) from employee);


select emp_name,salary,(select avg(salary) from employee) as Avg_Salary from employee;


insert into Employee values(105,"Ishika",1003,90000,20250201);


insert into Employee values(106,"Kashish",1002,40000,20150201);


insert into Employee values(107,"Krishan",1001,30000,20250401);


insert into Employee values(108,"Mohit",1001,38000,20230401);


insert into Employee values(109,"Bhumika",1004,38000,20260401);


insert into Employee values(110,"Harsh",1004,18000,20220401);


select * from employee;

select avg(salary) from employee;


select dept_id,avg(salary) from employee group by dept_id;


select * from employee where dept_id in (select dept_id from (select dept_id,avg(salary) as Avg_S from employee group by dept_id having Avg_S>Avg(salary)));


select * from employee where dept_id in (select dept_id from (select dept_id,avg(salary) as Avg_S from employee group by dept_id having Avg_S>Avg(salary)));

select dept_id,avg(salary) from employee group by dept_id;


select * from employee where dept_id in (select dept_id from (select dept_id,avg(salary) as Avg_S from employee group by dept_id having Avg_S>Avg(salary)) as t1);


select * from employee where dept_id in (select dept_id from (select dept_id,avg(salary) as Avg_S from employee group by dept_id) as t1 where Avg_S>(select Avg(salary) from employee));

commit;
