CREATE DATABASE SS03_BTTH;
USE SS03_BTTH;

CREATE TABLE PRODUCTS(
	product_id VARCHAR(10) PRIMARY KEY ,
    product_name VARCHAR(80) NOT NULL,
    product_size ENUM("L","M","XL"),
    product_price DECIMAL(10,2)
);

INSERT INTO PRODUCTS 
VALUES 
	("P01", "Áo sơ mi trắng", "L", 250000),
    ("P02", "Quần Jean xanh", "M", 450000),
    ("P03", "Áo thun Basic", "XL", 150000),
    ("P04", "Áo hoodie", NULL, -200000);
    
UPDATE PRODUCTS
SET product_price = 400000
WHERE product_id = "P02";

UPDATE PRODUCTS 
SET product_price = product_price*1.1;

DELETE FROM PRODUCTS
WHERE product_id = "P03";

SELECT * FROM PRODUCTS ;

SELECT product_name, product_size
FROM PRODUCTS
WHERE product_price>30000;


