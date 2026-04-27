CREATE DATABASE book_worm;
USE book_worm;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(15,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(20) UNIQUE,
    registration_date DATE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt Biếc', 'Văn học', 1, 85000, 1990),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Văn học', 1, 90000, 2008),
('Thám Tử Lừng Danh', 'Trinh thám', 2, 120000, 1934),
('Án Mạng Trên Chuyến Tàu Tốc Hành', 'Trinh thám', 2, 150000, 1934),
('Đắc Nhân Tâm', 'Kỹ năng', 3, 110000, 1936),
('Quẳng Gánh Lo Đi Và Vui Sống', 'Kỹ năng', 3, 105000, 1948),
('Tôi Thấy Hoa Vàng Trên Cỏ Xanh', 'Văn học', 1, 95000, 2010),
('ABC Cuộc Sống', 'Kỹ năng', 3, 99000, 1950);

INSERT INTO customers (full_name, email, phone) VALUES
('Trần Văn A', 'vana@gmail.com', '0901111111'),
('Nguyễn Thị B', 'thib@gmail.com', '0902222222'),
('Lê Văn C', 'vanc@gmail.com', '0903333333'),
('Phạm Thị D', 'thid@gmail.com', '0904444444'),
('Hoàng Văn E', 'vane@gmail.com', '0905555555');

INSERT INTO customers (full_name, email, phone) VALUES
('Khách Hàng Trùng', 'vana@gmail.com', '0906666666');

SELECT *
FROM books
WHERE category = 'Trinh thám'
AND price < 100000;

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

SELECT * FROM books;