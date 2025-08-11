CREATE DATABASE PROJECT1
USE PROJECT1
CREATE TABLE Garments (
    garment_id INT  AUTO_INCREMENT PRIMARY KEY,
    garment_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    size VARCHAR(10),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT DEFAULT 0
);

INSERT INTO Garments (garment_name, category, size, price, stock) VALUES
('Cotton Shirt', 'Shirt', 'M', 599.00, 20),
('Denim Jeans', 'Pants', 'L', 1099.00, 15),
('Formal Trousers', 'Pants', 'M', 899.00, 25),
('Silk Saree', 'Traditional', 'Free', 2499.00, 10),
('Kurti', 'Topwear', 'S', 499.00, 30),
('Hoodie', 'Winter Wear', 'L', 999.00, 18),
('T-Shirt', 'Casual', 'XL', 399.00, 22),
('Chinos', 'Pants', 'M', 799.00, 12),
('Lehenga', 'Traditional', 'Free', 2999.00, 6),
('Jacket', 'Winter Wear', 'L', 1299.00, 9);

CREATE TABLE Customers (
    customer_id INT auto_increment PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(100) DEFAULT 'Tamil Nadu'
);


INSERT INTO Customers (customer_name, phone, email) VALUES
('Arun Kumar', '+91 9876543210', 'arun.kumar@gmail.com'),
('Divya S', '+91 9123456789', 'divya.s@gmail.com'),
('Ramesh M', '+91 9988776655', 'ramesh.m@gmail.com'),
('Priya R', '+91 9090909090', 'priya.r@gmail.com'),
('Suresh B', '+91 9012345678', 'suresh.b@gmail.com'),
('Meena J', '+91 8888777766', 'meena.j@gmail.com'),
('Rahul V', '+91 7777666655', 'rahul.v@gmail.com'),
('Kavya L', '+91 6666555544', 'kavya.l@gmail.com'),
('Vignesh T', '+91 5555444433', 'vignesh.t@gmail.com'),
('Sandhya G', '+91 4444333322', 'sandhya.g@gmail.com');

CREATE TABLE Bills (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    bill_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);



INSERT INTO Bills (customer_id, bill_date, total_amount) VALUES
(1, '2025-08-01', 1598.00),
(2, '2025-08-01', 2499.00),
(3, '2025-08-01', 1398.00),
(4, '2025-08-02', 499.00),
(5, '2025-08-02', 2298.00),
(6, '2025-08-02', 799.00),
(7, '2025-08-02', 399.00),
(8, '2025-08-03', 1299.00),
(9, '2025-08-03', 2999.00),
(10, '2025-08-03', 999.00);

CREATE TABLE Bill_Details (
    bill_detail_id INT auto_increment PRIMARY KEY,
    bill_id INT,
    garment_id INT,
    quantity INT CHECK (quantity > 0),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (bill_id) REFERENCES Bills(bill_id),
    FOREIGN KEY (garment_id) REFERENCES Garments(garment_id)
);


INSERT INTO Bill_Details (bill_id, garment_id, quantity, subtotal) VALUES
(1, 1, 2, 1198.00),
(1, 7, 1, 399.00),
(2, 4, 1, 2499.00),
(3, 2, 1, 1099.00),
(3, 5, 1, 499.00),
(4, 5, 1, 499.00),
(5, 2, 2, 2198.00),
(6, 8, 1, 799.00),
(7, 7, 1, 399.00),
(8, 10, 1, 1299.00);

CREATE TABLE Staff (
    staff_id INT auto_increment PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female')),
    position VARCHAR(50),
    salary DECIMAL(10,2) CHECK (salary >= 0),
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(100) DEFAULT 'Tamil Nadu'
);

INSERT INTO Staff (staff_name, gender, position, salary, phone, email) VALUES
('Ravi Kumar', 'Male', 'Manager', 35000.00, '+91 9812345670', 'ravi.manager@gmail.com'),
('Sneha S', 'Female', 'Cashier', 20000.00, '+91 9823456781', 'sneha.cashier@gmail.com'),
('Manoj R', 'Male', 'Sales Executive', 18000.00, '+91 9834567892', 'manoj.sales@gmail.com'),
('Deepa L', 'Female', 'Sales Executive', 18000.00, '+91 9845678903', 'deepa.sales@gmail.com'),
('Arjun P', 'Male', 'Inventory Incharge', 22000.00, '+91 9856789014', 'arjun.inventory@gmail.com'),
('Keerthi V', 'Female', 'HR', 30000.00, '+91 9867890125', 'keerthi.hr@gmail.com'),
('Rahul D', 'Male', 'Accountant', 28000.00, '+91 9878901236', 'rahul.accounts@gmail.com'),
('Lakshmi T', 'Female', 'Customer Support', 17000.00, '+91 9889012347', 'lakshmi.support@gmail.com'),
('Karthik M', 'Male', 'Helper', 12000.00, '+91 9890123458', 'karthik.helper@gmail.com'),
('Nisha R', 'Female', 'Receptionist', 16000.00, '+91 9901234569', 'nisha.reception@gmail.com');


