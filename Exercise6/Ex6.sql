CREATE DATABASE md_ss04_ex6;
USE md_ss04_ex6;

CREATE TABLE products  (
	product_id VARCHAR(15) PRIMARY KEY NOT NULL,
    product_name  VARCHAR(150) NOT NULL,
	category  VARCHAR(25) NOT NULL,
	price DECIMAL(10, 2),
	quantity INT DEFAULT 1 
);
INSERT INTO products(product_id,product_name,category,price,quantity)
VALUE("SP001","LENOVO","Laptop",10000000,4),
	("SP002","SAMSUNG S25","Phone",4000000,5),
	("SP003","DELL","Laptop",7000000,3),
	("SP004","IPAD","Tablet",18000000,0),
	("SP005","IPHONE 14Pro","Phone",9000000,7);

SELECT * FROM products WHERE price BETWEEN 5000000 AND 15000000;
SELECT * FROM products WHERE category="Laptop" OR category="Tablet";
SELECT * FROM products WHERE product_name LIKE "SAM%";
SELECT * FROM products WHERE NOT category="Phone";

SET SQL_SAFE_UPDATES = 0;
UPDATE products SET price=price * 0.95 WHERE category="Laptop";
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM products;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM products WHERE quantity = 0;
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM products;