create database Book_Worm_DB;
use Book_Worm_DB;


create table authors (
    id int not null auto_increment,
    full_name varchar(100) not null,
    birth_year year,
    nationality varchar(50),
    constraint pk_authors primary key (id)
);
create table books (
    id int not null auto_increment,
    book_name varchar(200) not null,
    category varchar(100),
    author_id int not null,
    price decimal(10, 2) not null default 0,
    publish_year year,
    constraint pk_books primary key (id),
    constraint fk_books_author
        foreign key (author_id) references authors(id)
        on update cascade
        on delete restrict,
    constraint chk_price check (price >= 0)
);
create table customers (
    id int not null auto_increment,
    full_name varchar(100) not null,
    email varchar(150) not null,
    phone varchar(15) not null,
    registration_date date not null default (current_date),
    constraint pk_customers primary key (id),
    constraint uq_cust_email unique (email),
    constraint uq_cust_phone unique (phone)
);
insert into authors (full_name, birth_year, nationality) values
    ('Nguyễn Nhật Ánh',  1955, 'Việt Nam'),
    ('Agatha Christie',  1890, 'Anh'),
    ('Dale Carnegie',    1888, 'Mỹ');

insert into books (book_name, category, author_id, price, publish_year) values
    -- Văn học (tác giả: Nguyễn Nhật Ánh - id=1)
    ('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 85000, 2010),
    ('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 75000, 2008),
    ('Mắt biếc', 'Văn học', 1, 90000, 1990),

    -- Trinh thám (tác giả: Agatha Christie - id=2)
    ('Án mạng trên sông Nile', 'Trinh thám', 2, 120000, 1937),
    ('Mười người da đen nhỏ', 'Trinh thám', 2, 110000, 1939),
    ('Vụ án Roger Ackroyd', 'Trinh thám', 2, 115000, 1926),

    -- Kỹ năng (tác giả: Dale Carnegie - id=3)
    ('Đắc nhân tâm', 'Kỹ năng', 3, 100000, 1936),
    ('Quẳng gánh lo đi mà vui sống', 'Kỹ năng', 3, 95000, 1948);

insert into customers (full_name, email, phone, registration_date) values
    ('Trần Minh Khoa', 'khoa.tran@gmail.com', '0901111222', '2024-01-15'),
    ('Lê Thị Hương', 'huong.le@gmail.com', '0912222333', '2024-02-20'),
    ('Phạm Quốc Bảo', 'bao.pham@yahoo.com', '0923333444', '2024-03-05'),
    ('Nguyễn Thu Hà', 'ha.nguyen@outlook.com', '0934444555', '2024-04-10'),
    ('Võ Thanh Tùng', 'tung.vo@gmail.com', '0945555666', '2024-05-18');
    
    
-- Email 'khoa.tran@gmail.com' đã tồn tại (khách hàng Trần Minh Khoa - id=1)
-- Câu lệnh dưới đây sẽ bị lỗi vì vi phạm UNIQUE constraint trên cột email

insert into customers (full_name, email, phone, registration_date) values
    ('Trần Bảo Châu', 'khoa.tran@gmail.com', '0978888999', '2024-06-01');