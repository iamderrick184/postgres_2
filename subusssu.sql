CREATE TABLE products(
product_id INT PRIMARY KEY,
product_name VARCHAR NOT NULL,
price NUMERIC(10) NOT NULL,
quantity_available INT NOT NULL
);

SELECT * FROM products;

INSERT INTO products (product_id, product_name, price, quantity_available) VALUES
(121, 'Laptop', 800, 10),
(122, 'Smartphone', 500,15),
(123, 'Tablet', 300, 20),
(124, 'Headphones', 100, 30),
(125, 'Mouse', 20, 25),
(126, 'Keyboard', 50, 12),
(127, 'Monitor', 200, 8),
(128, 'Printer', 150, 5),
(129, 'External Hard Drive ',120, 0),
(130, 'USB Flash Drive',10,3);


SELECT 
SUM(price*quantity_available)AS "Total_price"
FROM products;

SELECT 
product_name, price
FROM products
WHERE price >100;

SELECT
product_id, product_name, price
FROM products
WHERE quantity_available = 0;

SELECT 
product_id, product_name, price AS original_price, price -(price * 0.10)AS discounted_price
FROM products;

select min(price) as Cheapest from products;
select max(price) as mostexpensive from products;
select sum(price) as Cheapest from products;

select * FROM PRODUCTS OFFSET 4 LIMIT 4;

SELECT * FROM PRODUCTS WHERE product_id between 125 AND 128;




DROP TABLE products