CREATE DATABASE restaurant_management_db;

USE restaurant_management_db;

CREATE TABLE products (
	Menu_ID INT PRIMARY KEY, 
    Item_Name VARCHAR(100), 
    Category VARCHAR(50),
    Unit_Price DECIMAL(10,2),
    Available_Quantity INT DEFAULT 0,
    DateAdded DATE);
    
    
INSERT INTO products VALUES
(1, 'Jollof Rice', 'Main', 90.00, 15, '2026-10-27'),
(2, 'Fried Rice', 'Main', 90.00, 15, '2026-10-27'),
(3, 'Grilled Chicken', 'Side', 70.00, 10, '2026-10-27'),
(4, 'Plantain', 'Extra', 50.00, 5, '2026-10-27'),
(5, 'Kelewele', 'Side', 50.00, 12, '2026-10-27'), 
(6, 'Assorted Noodles', 'Main', 95.00, 10, '2026-10-28'),
(7, 'Spring Rolls', 'Extra', 40.00, 20, '2026-10-28'), 
(8, 'Sobolo', 'Beverage', 30.00, 25, '2026-10-28');


CREATE TABLE customers (
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    Payment_type VARCHAR(20) NOT NULL,
    Amount DECIMAL (10,2) NOT NULL,
    Sale_Date DATE NOT NULL
    );

INSERT INTO customers (
    First_Name,
    Last_Name,
    Gender,
    Payment_type,
    Amount,
    Sale_Date
    ) VALUES
('Kwame', 'Mensah', 'Male', 'Cash', 200, '2025-01-05'), 
('Ama', 'Owusu', 'Female', 'Card', 300, '2025-01-06'), 
('Kofi', 'Asante', 'Male', 'Cash', 250, '2025-01-07'), 
('Akosua', 'Boateng', 'Female', 'Cash', 500, '2025-01-08'), 
('Yaw', 'Appiah', 'Male', 'Mobile Money', 200, '2025-01-09');


DESCRIBE products;

DESCRIBE customers;

SELECT * FROM products;

SELECT Item_Name, Category, Unit_Price FROM products;

ALTER TABLE Customers
ADD COLUMN City VARCHAR(50);

UPDATE Customers SET City = CASE Customer_ID 
WHEN 1 THEN 'Accra'
WHEN 2 THEN 'Kumasi'
WHEN 3 THEN 'Takoradi'
END;


SELECT * FROM customers;

ALTER TABLE products
RENAME COLUMN Unit_Price TO Price;

ALTER TABLE customers
DROP COLUMN City;

SELECT * FROM products;
SELECT * FROM customers;



/**

(a) Primary key is a column used to uniquely identify rows in a table
(b) Auto_increment generates a primary key values for each row added to the table
(c) Not null is a constraint the prevents the value in a column from being empty
(d) Unique ensure that values are not repeated in a column
(e) Default sets a value in a row when there are no entries

**/