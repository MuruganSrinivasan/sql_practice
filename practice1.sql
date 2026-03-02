create database employees
use employees
create table emp(emp_id int,ename varchar(25),dep varchar(15),salary int,age int)
insert into emp values(1,"aditi singh","hr",40000,28),(2,"raj mehtra","it",75000,32),(3,"sneha reddy","sales",55000,30),(4,"karan verma","it",80000,35),(5,"priya nair","hr",45000,26),(6,"ravi kumar","salea",60000,29),(7,"mohit jain","it",90000,40),(8,"pooja shan","hr",38000,25)
select*from emp
delete from emp where dep="sales"and age<
select*from emp
delete from emp where age>=38
select*from emp where dep!="hr"and age!=30
select*from emp where dep in ("hr","it","sales")and salary>60000
select*from emp where dep="it"and salary>70000
select*from emp where dep in ("hr","sales")
select*from emp where salary>50000
select*from emp where emp_id in (2,4,7)
select*from emp where salary<=45000
select*from emp where salary between 50000 and 60000
select*from emp where ename like"%a"
select*from emp where ename like "d_g%"
select distinct *from emp
select distinct salary from emp
select*from emp order by salary desc
select count(*)from emp
select sum(salary)from emp
select avg(salary)from emp
select max(salary)from emp
select min(salary)from emp

select count(emp_id)
select count(emp_id) as temp,salary from emp where ename like "%a" group by salary having temp>1
alter table emp change column salary income int
alter table emp change column income salary int
