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
    category varchar(10),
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

INSERT INTO books
VALUES 
    (1, 'Mat Biec', 'Novel', 1, 85000, 1990),
    (2, 'Cho Toi Xin', 'Novel', 1, 90000, 2008),
    (3, 'De Men Phieu', 'Story', 2, 75000, 1941),
    (4, 'Vo Nhat', 'Novel', 3, 68000, 1944),
    (5, 'Pride Prejudi', 'Classic', 4, 120000, 1813),
    (6, 'Tom Sawyer', 'Classic', 5, 110000, 1876),
    (7, 'Norwegian Woo', 'Novel', 6, 135000, 1987),
    (8, 'Les Miserable', 'Classic', 7, 150000, 1862);

INSERT INTO customers
VALUES 
    (1, 'Nguyen Van A', 'a@gmail.com', '0901234567', '2024-01-15 08:30:00'),
    (2, 'Tran Thi B', 'b@gmail.com', '0902345678', '2024-02-10 09:15:00'),
    (3, 'Le Van C', 'c@gmail.com', '0903456789', '2024-03-05 14:20:00'),
    (4, 'Pham Thi D', 'd@gmail.com', '0904567890', '2024-04-12 10:45:00'),
    (5, 'Hoang Van E', 'e@gmail.com', '0905678901', '2024-05-18 16:00:00');

INSERT INTO customers 
VALUE (6, 'Quan nguyen Honag', 'a@gmail.com', '0928177382');

-- sẽ bị lỗi do ràng buộc ở customers