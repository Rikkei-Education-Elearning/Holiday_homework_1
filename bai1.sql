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
    price decimal(15,0) not null default 0,
    publish_year int,
    foreign key (author_id) references authors(id),
    constrain number_limit check(price > 0) (price)
);

CREATE TABLE customers (
    id int primary key auto_increment,
    full_name varchar(20),
    email varchar(255) unique,
    phone varchar(30) unique,
    registation_date datetime default current_timestamp
);