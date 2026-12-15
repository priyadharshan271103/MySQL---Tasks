-- 3. Product Database – DQL
-- Create a product table with product_id, product_name, price, quantity and category. Insert 5 records and write SELECT queries to:
-- Display all products.
-- Display products with price greater than 1000.
-- Display products belonging to a particular category.
-- Display products using BETWEEN.
-- Sort products by price in descending order.

use college;
create table product (
product_id INT PRIMARY KEY,
product_name VARCHAR(50),
price DECIMAL(10,2),
quantity INT,
category VARCHAR(50)
);

insert into product values(1, 'Laptop', 55000, 10, 'Electronics'),
                          (2, 'Mobile', 20000, 15, 'Electronics'),
                          (3, 'Keyboard', 1500, 25, 'Accessories'),
						  (4, 'Mouse', 800, 30, 'Accessories'),
                          (5, 'Chair', 3500, 12, 'Furniture');
select * from product;
select * from product where price >= 1000;
select * from product where category="Electronics";
select * from product where price between 1000 and 20000;
select * from product order by price desc;