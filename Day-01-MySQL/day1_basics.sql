 create database college_db;

 use college_db;

create table students(
    -> id int auto_increment primary key, 
    -> name varchar(150) not null,
    -> course varchar(150) not null, 
    -> email varchar(250) not null unique,
    -> city varchar(150) not null,
    -> marks decimal(5,2) not null); 

insert into students(name,course,email,city,marks)values('Rakesh','Java','rakesh@gmail.com','Kendrapara',90.00),('Rohit','Python','rohit@gmail.com','Ranchi',78.00),('Asfan','React','asfan@gmail.com','Jajpur',80.00),('Abdul','NodeJs','abdul@gmailcom','Jajpur',99.00);
insert into students(name,course,email,city,marks)values('Biren','HTML','biren@gmail.com','Kendrapara',67.00),('Badal','Java','badal@gmail.com','Bhubaneswar',98.00),('Sonu','HTML','sonu@gmail.com','Cuttack',78.00),('Amrita','Botany','amrita@gmailcom','Jajpur',89.00);

select * from students;

select * from students where city='Jajpur';

select * from students order by marks desc;

select * from students order by marks desc limit 3;

update students set marks=97 where name='Rakesh';

select marks from students where name='Rakesh';

select marks from students where marks>80;

select marks from students where marks<70;

select name from students order by marks desc;

select * from students order by marks desc limit 5;

select name from students where name LIKE 'A%';

select count(*) as total_students from students;

  