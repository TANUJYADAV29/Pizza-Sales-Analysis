use gi;
select * from employee;
delimiter //
create procedure total_s_dept(in dept int)
begin 
select sum(salary) as total_salary from employee where dept_id = dept ;
end //

create procedure total(in dept int, in salary int)
begin 
select sum(salary) as total_salary from employee where dept_id = dept or salary > salary ;
end //
drop procedure test//
create procedure test ( in dept int , in sal int)
begin
select emp_name,salary from employee where dept_id = dept and salary > sal;
end //
call total_s_dept(1003)//
call test(1003,30000)//

create procedure test2(in dept int , out Total_Salary int)
begin
select sum(salary) into Total_Salary from employee where dept_id = dept ;
end //

call test2(1001,@Total_Salary)//
select emp_name,salary,@Total_Salary from employee where Dept_ID = 1001;

create procedure test3(inout total int)
begin
select sum(salary) into Total from employee where dept_id = total ;
end //

set @total = 1001 //

call test3(@total);

select @total;

select row_number() over (partition by dept_id order by salary) as s_n ,emp_name,salary,dept_id from employee;

select emp_name , salary , rank() over(order by salary desc) as ranking from employee;

select emp_name , salary , dense_rank() over(order by salary desc) as ranking from employee;

select emp_name, salary from (select emp_name , salary , dense_rank() over(order by salary desc) as ranking from employee) as t where ranking = 2;

select emp_name , salary , ntile(3) over() as tile from employee;

select emp_name , salary , sum(salary) over(partition by dept_id) as summ from employee;

select emp_name , salary , avg(salary) over(partition by dept_id) as avgg from employee;

select emp_name, salary , lead(salary,1) over(order by salary ) as l1 from employee;

select emp_name, salary , lag(salary,1) over(order by salary ) as l1 from employee;

select emp_name, salary , first_value(salary) over(order by salary ) as l1 from employee;

select emp_name, salary , last_value(salary) over(order by salary rows between unbounded preceding and unbounded following ) as l1 from employee;