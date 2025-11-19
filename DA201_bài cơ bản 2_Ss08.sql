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
