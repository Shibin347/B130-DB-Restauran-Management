CREATE DATABASE IF NOT EXISTS restaurant_management;
USE restaurant_management;

USE restaurant_management;

SELECT DATABASE();


CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE Menu_Items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    availability BOOLEAN DEFAULT TRUE
);


CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'Pending',
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);


CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    FOREIGN KEY (item_id)
        REFERENCES Menu_Items(item_id)
);


CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30) DEFAULT 'Pending',
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);


SHOW TABLES;


USE restaurant_management;

INSERT INTO Customers
(first_name, last_name, email, phone)
VALUES
('Arjun', 'Kumar', 'arjun@gmail.com', '9876543210'),
('Rahul', 'Thomas', 'rahul@gmail.com', '9876543211'),
('Anjali', 'Menon', 'anjali@gmail.com', '9876543212'),
('David', 'Wilson', 'david@gmail.com', '9876543213'),
('Kevin', 'Joseph', 'kevin@gmail.com', '9876543214');


INSERT INTO Menu_Items
(item_name, category, price, availability)
VALUES
('Chicken Burger', 'Fast Food', 8.50, TRUE),
('Margherita Pizza', 'Pizza', 10.00, TRUE),
('Chicken Pasta', 'Pasta', 11.50, TRUE),
('French Fries', 'Snacks', 3.50, TRUE),
('Coca Cola', 'Drinks', 2.50, TRUE),
('Chocolate Cake', 'Dessert', 4.50, TRUE);


INSERT INTO Orders
(customer_id, order_status)
VALUES
(1, 'Completed'),
(2, 'Completed'),
(3, 'Pending'),
(4, 'Completed'),
(5, 'Pending');


INSERT INTO Order_Items
(order_id, item_id, quantity, unit_price)
VALUES
(1, 1, 2, 8.50),
(1, 4, 1, 3.50),
(2, 2, 1, 10.00),
(2, 5, 2, 2.50),
(3, 3, 1, 11.50),
(3, 6, 1, 4.50),
(4, 1, 1, 8.50),
(4, 4, 2, 3.50),
(5, 2, 2, 10.00);


INSERT INTO Payments
(order_id, amount, payment_method, payment_status)
VALUES
(1, 20.50, 'Card', 'Paid'),
(2, 15.00, 'Cash', 'Paid'),
(3, 16.00, 'Card', 'Pending'),
(4, 15.50, 'Cash', 'Paid'),
(5, 20.00, 'Card', 'Pending');

SELECT COUNT(*) FROM Customers;

SELECT COUNT(*) FROM Menu_Items;

SELECT COUNT(*) FROM Orders;

SELECT COUNT(*) FROM Order_Items;

SELECT COUNT(*) FROM Payments;

SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_status,
    o.order_date
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id;


SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    m.item_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total_price
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Order_Items oi
    ON o.order_id = oi.order_id
JOIN Menu_Items m
    ON oi.item_id = m.item_id
ORDER BY o.order_id;


SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM Orders o
JOIN Customers c
    ON o.customer_id = c.customer_id
JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    c.first_name,
    c.last_name
ORDER BY o.order_id;



UPDATE Orders
SET order_status = 'Completed'
WHERE order_id = 3;


SELECT
    order_id,
    customer_id,
    order_status
FROM Orders;

INSERT INTO Menu_Items
(item_name, category, price, availability)
VALUES
('Temporary Test Food', 'Testing', 1.00, TRUE);

DELETE FROM Menu_Items
WHERE item_name = 'Temporary Test Food';

SELECT *
FROM Menu_Items
WHERE item_name = 'Temporary Test Food';


SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    p.amount,
    p.payment_method,
    p.payment_status
FROM Payments p
JOIN Orders o
    ON p.order_id = o.order_id
JOIN Customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;


SELECT
    (SELECT COUNT(*) FROM Customers) AS total_customers,
    (SELECT COUNT(*) FROM Menu_Items) AS total_menu_items,
    (SELECT COUNT(*) FROM Orders) AS total_orders,
    (SELECT COUNT(*) FROM Order_Items) AS total_order_items,
    (SELECT COUNT(*) FROM Payments) AS total_payments;


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'restaurant_management'
AND REFERENCED_TABLE_NAME IS NOT NULL;












