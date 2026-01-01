DROP DATABASE IF EXISTS pharmacy_management;
CREATE DATABASE pharmacy_management;
USE pharmacy_management;
CREATE TABLE user (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL
);
INSERT INTO user (user_name, password, role) VALUES
('admin', 'admin123', 'Admin'),
('pharmacist1', 'pharma123', 'Pharmacist'),
('cashier1', 'cash123', 'Cashier');
CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20)
);
INSERT INTO customer (customer_name, phone) VALUES
('Abel Tesfaye', '0912345678'),
('Mekdes Alemu', '0923456789'),
('Samuel Bekele', '0911223344'),
('Sara Yohannes', '0933445566');
CREATE TABLE supplier (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255)
);
INSERT INTO supplier (supplier_name, phone, address) VALUES
('Addis Pharma PLC', '0112345678', 'Addis Ababa'),
('HealthCare Suppliers', '0119876543', 'Adama'),
('Ethio Medical Distributors', '0114455667', 'Bahir Dar');
CREATE TABLE medicine (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    expiry_date DATE,
    supplier_id INT,

    FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id)
);
INSERT INTO medicine
(medicine_name, category, price, quantity, supplier_id)
VALUES
('Paracetamol 500mg', 'Painkiller', 5.00, 500, 1),
('Ibuprofen 400mg', 'Painkiller', 6.50, 350, 1),
('Amoxicillin 250mg', 'Antibiotic', 12.00, 300, 1),
('Ciprofloxacin 500mg', 'Antibiotic', 18.00, 200, 2),
('Vitamin C 1000mg', 'Supplement', 8.00, 400, 2),
('ORS Sachet', 'Supplement', 4.00, 600, 3);
CREATE TABLE purchase (
    purchase_id INT AUTO_INCREMENT PRIMARY KEY,
    purchase_date DATE NOT NULL,
    invoice_number VARCHAR(100),
    total_amount DECIMAL(10,2),
    medicine_id INT,
    supplier_id INT,

    FOREIGN KEY (medicine_id) REFERENCES medicine(medicine_id),
    FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id)
);
INSERT INTO purchase
(purchase_date, invoice_number, total_amount, medicine_id, supplier_id)
VALUES
('2024-06-01', 'INV-1001', 2500.00, 1, 1),
('2024-06-03', 'INV-1002', 2100.00, 2, 1),
('2024-06-05', 'INV-1003', 3600.00, 3, 1),
('2024-06-10', 'INV-2001', 3000.00, 4, 2),
('2024-06-12', 'INV-2002', 3200.00, 5, 2),
('2024-06-15', 'INV-3001', 2400.00, 6, 3);
CREATE TABLE sale (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_date DATE NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2),
    medicine_id INT,
    customer_id INT,
    user_id INT,

    FOREIGN KEY (medicine_id) REFERENCES medicine(medicine_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (user_id) REFERENCES user(user_id)
);
INSERT INTO sale
(sale_date, quantity, total_amount, medicine_id, customer_id, user_id)
VALUES
('2024-07-01', 10, 50.00, 1, 1, 2),
('2024-07-01', 5, 32.50, 2, 2, 2),
('2024-07-02', 6, 72.00, 3, 3, 2),
('2024-07-03', 4, 72.00, 4, 4, 3),
('2024-07-03', 8, 64.00, 5, 1, 3),
('2024-07-04', 15, 60.00, 6, 2, 3);
SHOW TABLES;

SELECT * FROM user;
SELECT * FROM customer;
SELECT * FROM supplier;
SELECT * FROM medicine;
SELECT * FROM purchase;
SELECT * FROM sale;
