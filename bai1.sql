CREATE database book_manager; 

use book_manager;

CREATE TABLE authors (
    id int primary key auto_increment,
    full_name varchar(20),
    birth_year datetime,
    nationality varchar(10)
);

CREATE TABLE books(
    id int primary key auto_increment,
    book_name varchar(20),
    category varchar(20),
    author_id int,
    price decimal(15,0) not null default 0 check(price > 0),
    publish_year int,
    foreign key (author_id) references authors(id)
    
);

CREATE TABLE customers (
    id int primary key auto_increment,
    full_name varchar(20),
    email varchar(255) unique,
    phone varchar(30) unique,
    registation_date datetime default current_timestamp
);


INSERT INTO authors
VALUES 
    (1, 'Nguyen Nhat Anh', '1955-05-07 00:00:00', 'Viet Nam'),
    (2, 'To Hoai', '1920-09-27 00:00:00', 'Viet Nam'),
    (3, 'Nam Cao', '1915-10-29 00:00:00', 'Viet Nam');

INSERT INTO books (id, book_name, category, author_id, price, publish_year)
VALUES 
    (1, 'Mat Biec', 'Tieu thuyet', 1, 85000, 1990),
    (2, 'Cho Toi Xin', 'Tieu thuyet', 1, 90000, 2008),
    (3, 'De Men Phieu', 'Truyen', 2, 75000, 1941),
    (4, 'Vo Nhat', 'Tieu thuyet', 3, 68000, 1944),
    (5, 'Pride Prejudi', 'Kinh dien', 2, 120000, 1813),
    (6, 'Tom Sawyer', 'Kinh dien', 1, 110000, 1876),
    (7, 'Norwegian Woo', 'Tieu thuyet', 2, 135000, 1987),
    (8, 'Les Miserable', 'Trinh tham', 3, 150000, 1862);

INSERT INTO customers (id, full_name, email, phone, registation_date)
VALUES 
    (1, 'Nguyen Van A', 'a@gmail.com', '0901234567', '2024-01-15 08:30:00'),
    (2, 'Tran Thi B', 'b@gmail.com', '0902345678', '2024-02-10 09:15:00'),
    (3, 'Le Van C', 'c@gmail.com', '0903456789', '2024-03-05 14:20:00'),
    (4, 'Pham Thi D', 'd@gmail.com', '0904567890', '2024-04-12 10:45:00'),
    (5, 'Hoang Van E', 'e@gmail.com', '0905678901', '2024-05-18 16:00:00');

INSERT INTO customers (id, full_name, email, phone, registation_date)
VALUE (6, 'Quan nguyen Honag', 'a@gmail.com', '0928177382');

-- sẽ bị lỗi do ràng buộc ở customers

SELECT * FROM books 
WHERE category = 'Trinh tham' AND price < 100000;

SELECT * 
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books 
SET price = price * 0.9
WHERE publish_year < 2020;

