CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories (
    Category_ID INT AUTO_INCREMENT PRIMARY KEY,
    Category_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    Product_id INT AUTO_INCREMENT PRIMARY KEY,   
    Product_name VARCHAR(100) NOT NULL,    
    Price DECIMAL(15,0) NOT NULL,                 
    Stock INT NOT NULL,                          
    Category_id INT,                             
    FOREIGN KEY (Category_id) REFERENCES Categories(Category_ID)
);
UPDATE Products
SET Price = 26000000
WHERE Product_name = 'Iphone 15';

UPDATE Products
SET Stock = Stock + 10
WHERE Category_id = (
    SELECT Category_ID 
    FROM Categories 
    WHERE Category_Name = 'Điện tử'
);
DELETE FROM Products
WHERE Product_id = 4;

DELETE FROM Products
WHERE Price < 1000000;

SELECT * FROM Products;
SELECT * FROM Products
WHERE Stock > 15;
