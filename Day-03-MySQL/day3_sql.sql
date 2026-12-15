create table student(
    -> student_id int auto_increment primary key,
    -> student_name varchar(100) not null,
    -> student_address varchar(150) not null,
    -> student_age int not null);

 create table course(
    -> course_id int auto_increment primary key,
    -> student_id int not null,
    -> foreign key(student_id) references student(student_id)); 

insert into student(student_name,student_address,student_age)values('Rakesh','Kendrapara',25),('Amrita','Jajpur',23),('Biswajit','Cuttack',26),('Sonali','Bhubaneswar',22);

insert into course(student_id)values(1),(3),(4),(2);

 select course.course_id,student.student_name,student.student_age from student INNER JOIN course ON student.student_id=course.course_id;

  select student.student_id,course.course_id,student.student_name
    -> from student
    -> LEFT JOIN course
    -> ON student.student_id=course.student_id;

select student.student_id,student.student_name,course.course_id
    -> from student
    -> LEFT JOIN course
    -> ON student.student_id=course.student_id;

 select course.course_id,student.student_id,student.student_name
    -> from student
    -> RIGHT JOIN course
    -> ON student.student_id=course.student_id;

SELECT
    ->     student.student_name,
    ->     student.student_id,
    ->     course.course_id
    -> FROM student
    -> LEFT JOIN course
    -> ON student.student_id = course.student_id
    -> 
    -> UNION
    -> 
    -> SELECT
    ->     student.student_name,
    ->     student.student_id,
    ->     course.course_id
    -> FROM student
    -> RIGHT JOIN course
    -> ON student.student_id = course.student_id;

 create table employee(
    -> id int auto_increment primary key,
    -> name varchar(100) not null,
    -> email varchar(150) not null unique,
    -> department varchar(100) not null,
    -> age int not null,
    -> address varchar(200) not null,
    -> salary decimal(10,2)); 

INSERT INTO employee
    -> (name, email, department, age, address, salary)
    -> VALUES
    -> ('Rakesh Nayak', 'rakesh@gmail.com', 'IT', 25, 'Kendrapara', 35000.00),
    -> ('Amrita Das', 'amrita@gmail.com', 'HR', 23, 'Jajpur', 28000.00),
    -> ('Biswajit Sahu', 'biswajit@gmail.com', 'Finance', 26, 'Cuttack', 42000.00),
    -> ('Sonali Mishra', 'sonali@gmail.com', 'IT', 22, 'Bhubaneswar', 32000.00),
    -> ('Asfan Khan', 'asfan@gmail.com', 'Marketing', 24, 'Jajpur', 30000.00),
    -> ('Abdul Rahman', 'abdul@gmail.com', 'IT', 27, 'Kendrapara', 50000.00),
    -> ('Priya Das', 'priya@gmail.com', 'HR', 25, 'Cuttack', 38000.00),
    -> ('Rahul Kumar', 'rahul@gmail.com', 'Sales', 29, 'Patna', 45000.00),
    -> ('Neha Sharma', 'neha@gmail.com', 'Finance', 28, 'Bhubaneswar', 48000.00),
    -> ('Suman Behera', 'suman@gmail.com', 'Marketing', 23, 'Puri', 26000.00);

create table department(
    -> id int auto_increment primary key,
    -> name varchar(100) not null unique);

insert into department(name)values('IT'),
    -> ('HR'),
    -> ('Finance'),
    -> ('Marketing'),
    -> ('Sales');

alter table employee 
    -> add deptno int;

update employee e
    -> join department d
    -> on e.department = d.name
    -> set e.deptno = d.id;

 alter table employee
    -> modify deptno int not null;

 alter table employee
    -> modify salary decimal(10,2) not null;

alter table employee
add CONSTRAINT fk_employee_department 
foreign key(deptno) REFERENCES department(id);

alter table employee
    -> drop department;

 select employee.name,department.name
    -> from employee
    -> left join department
    -> on employee.deptno=department.id;

 select department.name,employee.name
    -> from employee
    -> right join department
    -> on employee.deptno=department.id;

select employee.name,department.name
    -> from employee
    -> inner join department
    -> on employee.deptno=department.id;

select distinct address from employee;

 select distinct name from department;

  select sum(salary) from employee;

   select min(age) from employee;

   select name 
    -> from employee
    -> where name like '%A';

    select name from employee where name like '%A%';

    select * from employee
    -> where salary between 20000 and 30000;

    select * from employee
    -> where address in('Kendrapara','Jajpur');


select * from employee
    -> where salary>25000 && address in ('Kendrapara');

select curdate();

 SELECT DATEDIFF('2026-12-15', '2026-12-10');

 select datediff(curdate() + interval 5 day,curdate());