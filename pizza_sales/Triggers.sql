use gi;

select *  from employee;

select dept_ID,avg(Salary) from employee group by dept_ID;

select * from employee e where dept_ID in ( select dept_ID from (select dept_ID,avg(Salary) from employee group by dept_ID) as t1 where e.dept_ID=t1.dept_ID);


select * from employee e1 where e1.salary> ( select avg(e2.salary) from employee e2 where e1.dept_ID=e2.dept_ID);


create table Avg_salary as ( select dept_ID,avg(Salary) as Avg_S from employee group by dept_ID);


select * from Avg_salary;


create view Avg_Salary_V as ( select dept_ID,avg(Salary) as Avg_S from employee group by dept_ID);


select * from Avg_Salary_V;

insert into employee values(111,"Nitish",1001,100000,20270707);

select * from employee;

select * from Avg_salary;


select * from Avg_Salary_V;


delimiter //

select * from Avg_Salary_V //
create trigger Salary_increment_checker before update on employee for each row
begin
if (new.salary-old.salary)>old.salary*0.05 then
signal sqlstate '45000' set message_text = 'Itni jyada nhi bda skte hai';
end if;
end //

select * from employee //

update employee set salary=43000 where Emp_ID=101//


update employee set salary=42000 where Emp_ID=101//


create table salary_Log(ID int,Old_S int,New_S int,Update_Date date)//


create trigger Salary_backup after update on employee for each row
begin
if new.salary!=old.salary then
insert into salary_Log values(old.Emp_ID,old.Salary,new.Salary,curdate());
end if;
end //

update employee set Emp_name="Sunil Kumar" where Emp_ID=101//


select * from employee //

select * from salary_Log //


update employee set Salary=43000 where Emp_ID=101//


select * from salary_Log //

