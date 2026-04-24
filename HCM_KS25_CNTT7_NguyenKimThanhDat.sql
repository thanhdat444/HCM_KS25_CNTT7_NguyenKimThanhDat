CREATE DATABASE ShopManager;

USE ShopManager;

CREATE TABLE Categories(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products(
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL, 
    stock INT NOT NULL,
    category_id INT,
    
    FOREIGN KEY(category_id) REFERENCES Categories(category_id)
);

INSERT INTO Categories
VALUES 
(NULL , 'Điện tử'),
(NULL , 'Thời trang');

INSERT INTO Products
VALUES
(NULL, 'iPhone 15', 25000000, 10 , 1),
(NULL, 'Samsung S23', 20000000, 5 , 1),
(NULL, 'Áo sơ mi nam', 500000 , 50 , 2),
(NULL, 'Giày thể thao', 1200000 , 20 , 2);

SET SQL_SAFE_UPDATES = 0;

UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';

UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM Products
WHERE product_id = 4
OR price < 1000000;

SELECT * FROM Products;

SELECT product_name FROM Products
WHERE stock > 15;