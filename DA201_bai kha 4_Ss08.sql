create database session08_db2;
use session08_db2;
create table products(
  product_id int primary key,
  product_name VARCHAR(100),
  category VARCHAR(200),
  price DECIMAL
);

create table orders(
  order_id int primary key,
  customer_id int,
  order_date date,
  total_amount DECIMAL
);

SELECT 
    category,
    COUNT(*) AS number_of_products
FROM Products
GROUP BY category;

SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;

SELECT 
    category,
    COUNT(*) AS product_count,
    AVG(price) AS avg_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM Products
GROUP BY category;

SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING total_spent > 1000;

SELECT 
    category,
    COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING product_count > 5;

SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;

