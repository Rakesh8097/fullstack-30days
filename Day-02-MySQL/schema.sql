create database library_db;

use library_db;

create table categories(
    -> category_id int auto_increment primary key,
    -> category_name varchar(100) not null unique);

    create table books(
    -> id int auto_increment primary key,
    -> title varchar(100) not null,
    -> author varchar(100) not null,
    -> isbn varchar(30) not null unique,
    -> category_id int not null,
    -> quantity int not null default 1,
    -> check (quantity>=0),
    -> foreign key(category_id) references categories(category_id) 
    -> );

    CREATE TABLE members (
    ->     member_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     name VARCHAR(100) NOT NULL,
    ->     email VARCHAR(150) NOT NULL UNIQUE,
    ->     phone VARCHAR(15) UNIQUE,
    ->     join_date DATE NOT NULL DEFAULT (CURRENT_DATE)
    -> );

    CREATE TABLE issues (
    issue_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,

    CHECK (due_date >= issue_date),

    FOREIGN KEY (member_id)
    REFERENCES members(member_id),

    FOREIGN KEY (book_id)
    REFERENCES books(book_id)
);

CREATE TABLE fines (
    ->     fine_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     issue_id INT NOT NULL UNIQUE,
    ->     amount DECIMAL(8,2) NOT NULL,
    ->     payment_status VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    -> 
    ->     CHECK (amount > 0),
    ->     CHECK (payment_status IN ('Paid', 'Unpaid')),
    -> 
    ->     FOREIGN KEY (issue_id)
    ->     REFERENCES issues(issue_id)
    -> );

    