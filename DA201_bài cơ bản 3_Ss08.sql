create database session08_db;
use session08_db;
create table product(
   product_id int primary key,
   product_name varchar(100),
   price DECIMAL,
   stock_quantity int
);

create table customer(
  customer_id int primary key,
  customer_name varchar(100),
  city varchar(50)
 );
 
 create table orders(
   order_id int primary key,
   customer_id int,
   foreign key(customer_id) references customer(customer_id),
   order_date date,
   total_amount DECIMAL
);

-- sử dụng count đếm tổng số sản phẩm hiện có trong bảng product, đặt tên cột kết quả là total_product

SELECT 
    COUNT(*) AS total_product
FROM Product;

-- sử dụng sum Tính tổng giá trị của tất cả các đơn hàng đã được ghi nhận trong bảng Orders. Đặt tên cột kết quả là total_revenue.
SELECT 
    SUM(total_amount) AS total_revenue
FROM Orders;

-- Sử dụng AVG:Tính giá bán trung bình của tất cả các sản phẩm trong bảng Products. Đặt tên cột kết quả là average_price.
SELECT 
    AVG(price) AS average_price
FROM Product;

-- Sử dụng MIN và MAX:
SELECT 
    MAX(total_amount) AS max_order_amount
FROM Orders;
SELECT 
    MIN(total_amount) AS min_order_amount
FROM Orders;

-- Kết hợp với WHERE
SELECT 
    COUNT(*) AS hanoicustomercount
FROM Customer
WHERE city = 'Hanoi';

create table employees(
  employee_id int primary key,
  full_name varchar(200),
  department varchar(50),
  salary DECIMAL,
  hiredate date
);

SELECT 
    COUNT(*) AS number_of_employees
FROM Employees;

SELECT 
    SUM(salary) AS total_monthly_salary
FROM Employees;

SELECT 
    AVG(salary) AS average_salary
FROM Employees;

SELECT 
    MAX(salary) AS highest_salary
FROM Employees;

SELECT 
    MIN(salary) AS lowest_salary
FROM Employees;

SELECT 
    MIN(hiredate) AS earliesthiredate
FROM Employees;

SELECT 
    SUM(salary) AS itdepartmentsalary
FROM Employees
WHERE department = 'IT';

create table books(
book_id int primary key,
title varchar(200),
author varchar(50),
publication_year int,
pages int
);

create table BorrowingRecords(
record_id int primary key,
book_id int,
foreign key(book_id) references books(book_id),
borrow_date date
);

SELECT 
    COUNT(*) AS total_books
FROM Books;

SELECT 
    SUM(pages) AS total_pages_in_library
FROM Books;

SELECT 
    AVG(pages) AS average_pages_per_book
FROM Books;

SELECT 
    MIN(publication_year) AS oldest_book_year
FROM Books;

SELECT 
    MAX(publication_year) AS newest_book_year
FROM Books;

SELECT 
    MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;

SELECT 
    COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;

