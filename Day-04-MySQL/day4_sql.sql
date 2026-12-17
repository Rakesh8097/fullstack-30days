select * from employee
    -> where salary = (select max(salary) from employee);

select * from employee
    -> where salary = (select min(salary) from employee);

alter table department
    -> add location varchar(50);

UPDATE department SET location = 'Bhubaneswar' WHERE id = 1;

UPDATE department SET location = 'Hyderabad' WHERE id = 2;

UPDATE department SET location = 'Mumbai' WHERE id = 3;

select * from employee
    -> where deptno in(select id from department where location = 'mumbai');

SELECT
    ->     employee.id,
    ->     employee.name,
    ->     employee.email,
    ->     employee.age,
    ->     employee.address,
    ->     employee.salary,
    ->     employee.deptno,
    ->     department.location
    -> FROM employee
    -> LEFT JOIN department
    -> ON employee.deptno = department.id;

select e.name,e.salary
    -> from employee e
    -> where e.salary>(select AVG(salary) 
    -> from employee
    -> where deptno=e.deptno);

 select avg(salary) from employee
    -> where deptno=2;

select name,email,address,deptno
    -> from employee
    -> where deptno in(select id from department where location='Bhubaneswar');

 select name,email,age from employee where address like 'B%';

 select max(salary) as second_highest
    -> from employee
    -> where salary <(select max(salary) from employee);

create view temp_table as
    -> select name,email,salary
    -> from employee
    -> where salary>25000;

select * from temp_table;
+---------------+--------------------+----------+
| name          | email              | salary   |
+---------------+--------------------+----------+
| Rakesh Nayak  | rakesh@gmail.com   | 35000.00 |
| Amrita Das    | amrita@gmail.com   | 28000.00 |
| Biswajit Sahu | biswajit@gmail.com | 42000.00 |
| Sonali Mishra | sonali@gmail.com   | 32000.00 |
| Asfan Khan    | asfan@gmail.com    | 30000.00 |
| Abdul Rahman  | abdul@gmail.com    | 50000.00 |
| Priya Das     | priya@gmail.com    | 38000.00 |
| Rahul Kumar   | rahul@gmail.com    | 45000.00 |
| Neha Sharma   | neha@gmail.com     | 48000.00 |
| Suman Behera  | suman@gmail.com    | 26000.00 |
+---------------+--------------------+----------+

create index idx_deptno
    -> on employee(deptno);

 show index from employee;

 explain select * from employee;
+-------------------------------------------------+
| EXPLAIN                                         |
+-------------------------------------------------+
| -> Table scan on employee  (cost=1.35 rows=11)
 |
+-------------------------------------------------+
1 row in set, 1 warning (0.003 sec)

 explain select * from employee
    -> where salary>25000;
+--------------------------------------------------------------------------------------------------------------------+
| EXPLAIN                                                                                                            |
+--------------------------------------------------------------------------------------------------------------------+
| -> Filter: (employee.salary > 25000.00)  (cost=1.35 rows=3.67)
    -> Table scan on employee  (cost=1.35 rows=11)
 |
+--------------------------------------------------------------------------------------------------------------------+
1 row in set, 1 warning (0.001 sec)

 CREATE PROCEDURE getEmployee()
    -> BEGIN
    ->     SELECT * FROM employee;
    -> END //
 DELIMITER ;

 CALL getEmployee();

 create procedure getDepartment()
    -> BEGIN
    -> select * from department;
    -> END //
DELIMITER;

create procedure getAddress(IN emp_id int)
    -> BEGIN
    -> select name,email,address 
    -> from employee
    -> where id = emp_id;
    -> END //
DELIMITER;

CALL getAddress(3);

 SHOW FULL TABLES WHERE Table_type = 'VIEW';
+-----------------------------+------------+
| Tables_in_studentmanagement | Table_type |
+-----------------------------+------------+
| temp_table                  | VIEW       |
+-----------------------------+------------+
1 row in set (0.008 sec)

 SHOW CREATE VIEW temp_table;
+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
| View       | Create View                                                                                                                                                                                                                                          | character_set_client | collation_connection |
+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
| temp_table | CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `temp_table` AS select `employee`.`name` AS `name`,`employee`.`email` AS `email`,`employee`.`salary` AS `salary` from `employee` where (`employee`.`salary` > 25000) | utf8mb4              | utf8mb4_0900_ai_ci   |
+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+----------------------+----------------------+
1 row in set (0.000 sec)

CREATE TRIGGER update_timestamp 
BEFORE UPDATE ON user 
FOR EACH ROW BEGIN     SET NEW.updated_at = CURRENT_TIMESTAMP; 
END//
DELIMITER;
insert into user(name,email)values('Rakesh','rakesh@gmail.com');
UPDATE user
    -> SET email = 'rakesh123@gmail.com'
    -> WHERE id = 1;
select * from user;
+----+--------+---------------------+---------------------+
| id | name   | email               | updated_at          |
+----+--------+---------------------+---------------------+
|  1 | Rakesh | rakesh123@gmail.com | 2026-12-16 21:05:30 |
+----+--------+---------------------+---------------------+
1 row in set (0.000 sec)


DELIMITER //
mysql> create trigger prevent_insert
    -> before insert on employee
    -> for each row
    -> begin
    -> signal sqlstate '45000'
    -> set message_text='You can not insert data in it.';
    -> end //
insert into employee(name,email)values('Asfan','asfan@gmail.com');
ERROR 1644 (45000): You can not insert data in it.


