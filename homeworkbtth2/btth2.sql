create database book_worm;
use book_worm;

create table authors (
    author_id int auto_increment primary key,
    full_name char(50) not null,
    birth_year int,
    nationality varchar(50)
);

create table books (
    id int primary key auto_increment,
    book_name char(150) not null,
    category varchar(100),
    author_id int,
    price decimal(10,2) not null default 0 check (price >= 0),
    publish_year int,
        foreign key (author_id)
        references authors(author_id)
);

create table customers (
    id int auto_increment primary key,
    full_name char(50) not null,
    email char(50) unique not null,
    phone char(10) unique not null,
    registration_date timestamp default current_timestamp
);

insert into authors(
full_name , birth_year , nationality)
 values('Nguyễn Du','1765','Việt Nam'),
 ('Ngô Tất Tố','1893','Việt Nam'),
 ('Vũ Trọng Phụng','1912 ','Việt Nam');
 
 
insert into books (
book_name, category, author_id, price, publish_year)
 values
('Dế Mèn Phiêu Lưu Ký', 'Văn học', 1, 50000, 1941),
('Tắt Đèn', 'Văn học', 1, 45000, 1937),
('Sherlock Holmes Toàn Tập', 'Trinh thám', 2, 120000, 1892),
('Mật Mã Da Vinci', 'Trinh thám', 2, 150000, 2003),
('Đắc Nhân Tâm', 'Kỹ năng', 1, 90000, 1936),
('7 Thói Quen Hiệu Quả', 'Kỹ năng', 1, 110000, 1989),
('Lập Trình Java Cơ Bản', 'CNTT', 2, 130000, 2020),
('SQL Cho Người Mới Bắt Đầu', 'CNTT', 2, 100000, 2022);
 
 
 insert into customers (
 full_name, email, phone) 
 values
('Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678'),
('Trần Thị Bình', 'binh.tran@gmail.com', '0923456789'),
('Lê Minh Cường', 'cuong.le@gmail.com', '0934567890'),
('Phạm Thu Dung', 'dung.pham@gmail.com', '0945678901'),
('Hoàng Gia Huy', 'huy.hoang@gmail.com', '0956789012');

insert into customers (
 full_name, email, phone) 
 values
('Hữa Xuân Huy', 'huy.hoang@gmail.com', '0956789999');

-- nó sẽ không thêm được bởi vì email đã thêm thuộc tính uniqe là chỉ duy nhất thoi k được được trùng nên nó sẽ loại bỏ và không tạo dữ liệu