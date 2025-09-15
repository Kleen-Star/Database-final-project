CREATE DATABASE libraryDB;

USE libraryDB;

CREATE TABLE genre (
id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
genre VARCHAR(20)
);

CREATE TABLE books (
id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
title VARCHAR(50),
pub_year VARCHAR (20),
isbn CHAR(20) UNIQUE,
genre_id INT,
publisher VARCHAR(20),
FOREIGN KEY(genre_id) REFERENCES genre(id)
);

CREATE TABLE author (
id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
first_name VARCHAR(20),
last_nme VARCHAR(20),
addres VARCHAR(50)
);

CREATE TABLE reader(
id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
first_name VARCHAR(20),
last_name VARCHAR(20),
email VARCHAR(20),
address VARCHAR(50)
);

CREATE TABLE librarian (
id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
first_name VARCHAR(20),
last_name VARCHAR(20),
email VARCHAR(20),
address VARCHAR(50),
salary INT,
start_date DATE
);

CREATE TABLE borrowed (
id INT PRIMARY KEY AUTO_INCREMENT,
book_id INT,
author_id INT,
reader_id INT,
signed_by INT,
borrow_date DATE,
due_date DATE,
return_date DATE,
FOREIGN KEY(book_id)  REFERENCES books(id),
FOREIGN KEY(author_id)  REFERENCES author(id),
FOREIGN KEY(reader_id)  REFERENCES reader(id),
FOREIGN KEY(signed_by)  REFERENCES librarian(id)
);