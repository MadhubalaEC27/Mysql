use management;
create table college(
id  int primary key,
name varchar(10),
dept varchar(5));
insert into college values
(1,'ashok','CSE'),
(2,'aswin','ECE'),
(3,'priya','null'),
(4,'madhu','mech');
select*from college;
alter table college add dept_id int;
update college set dept_id=104 where id=4;
alter table college drop  column dept;
create table manage(
dept_id int,
dept varchar(5));
insert into manage values
(101,'CSE'),
(102,'ECE'),
(103,'IT');
select*from manage;
select c.id,c.name,m.dept from college c left join manage m on c.dept_id=m.dept_id;
 
SELECT m.dept_id, m.dept,
       COUNT(c.id) AS total_students
FROM manage m
LEFT JOIN college c
ON m.dept_id = c.dept_id
GROUP BY m.dept_id, m.dept;

select c.name,m.dept from college c right join manage m on c.dept_id=m.dept_id;
select c.name,m.dept from college c left join manage m on c.dept_id=m.dept_id 
order by c.name,m.dept asc;
