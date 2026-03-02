create database cse1
use cse1
create table salary (sid int primary key ,srange int)
create table dept(did int primary key,dname varchar(20))
create table emp (regid int primary key,name varchar(20),sid int,deptid int, FOREIGN KEY(sid) references salary (sid),FOREIGN KEY (deptid) references dept(did))
create table empdetails (sno int primary key , regid int, ename varchar (25),p_no varchar(15),age int,place varchar(20),FOREIGN KEY(regid) references emp(regid))
insert into salary (sid  ,srange ) values (1,45000),(2,35000),(3,52000),(4,200000),(5,80000)
insert into dept(did ,dname) values (101,"raj"),(102,"vivke"),(103,"babu"),(104,"narayanan"),(105,"GJ")
select* from salary
select* from dept
update dept set dname="senior" where did=102
update dept set dname="junior" where did=101
update dept set dname="frontend" where did=103
update dept set dname="manager" where did=104
update dept set dname="hr" where did=105
insert into emp (regid, name, sid, deptid) values(1, 'Karthik', 1, 101),(2, 'Arun', 2, 102),(3, 'Vijay', 3, 103),(4, 'Siva', 4, 104),(5, 'Rahul', 5, 105),(10, 'Surya', 5, 101);
insert into empdetails (sno, regid, ename, p_no, age, place) values(1, 1, 'Karthik', '9876543210', 22, 'Chennai'),(2, 2, 'Arun', '9123456780', 24, 'Madurai'),(3, 3, 'Vijay', '9988776655', 23, 'Salem'),(4, 4, 'Siva', '9090909090', 25, 'Coimbatore'),(5, 5, 'Rahul', '9000011111', 26, 'Trichy')
select a.sid, a.srange, b.regid, b.name, b.deptid from salary as a right join emp as b on a.sid = b.sid;
select a.sid, a.srange, b.regid, b.name, b.deptid from salary as a right join emp as b on a.sid = b.sid;
select a.sid,a.srange,b.regid,b.name,c.dname,d.age,d.place from salary a INNER JOIN emp b ON a.sid = b.sid INNER JOIN dept c ON b.deptid = c.did INNER JOIN empdetails d ON b.regid = d.regid;
select*from ename