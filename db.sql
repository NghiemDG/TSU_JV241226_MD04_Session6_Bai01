create database ss06_ex01;
use ss06_ex01;

create table Customer(
    id bigint primary key auto_increment,
    username varchar(100) not null ,
    password varchar(100) not null ,
    phone varchar(10) not null ,
    address varchar(100) not null ,
    gender varchar(100),
    email varchar(100) not null unique ,
    role enum('ADMIN','USER') not null default 'USER'
);
INSERT INTO customer (username, password, phone, address, gender, email, role)
VALUES
    ('nva', '123123', '0901234567', 'Hà Nội', 'Nam', 'nguyenvana@example.com', 'USER'),
    ('admin', 'admin', '0988888888', 'TP HCM', 'Nam', 'admin01@example.com', 'ADMIN');

-- 4. Xem dữ liệu
SELECT * FROM customer;

delimiter $$
create procedure login(username_in varchar(100), password_in varchar(100))
begin
    select * from Customer where username = username_in and password = password_in;
end $$
delimiter $$

call login('admin','admin');
