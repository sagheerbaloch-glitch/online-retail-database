-- DATABASE: Online Retail System

CREATE DATABASE IF NOT EXISTS OnlineRetailDB;
USE OnlineRetailDB;

-- ===============================================
-- TABLE: Category
-- ===============================================
CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT
);

INSERT INTO Category (category_name, description) VALUES
('Electronics', 'Devices and gadgets'),
('Home Appliances', 'Appliances for household use'),
('Clothing', 'Men, Women, and Kids clothing'),
('Sports', 'Sports equipment and accessories'),
('Beauty', 'Cosmetics and beauty products');

-- ===============================================
-- TABLE: Supplier
-- ===============================================
CREATE TABLE Supplier (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

INSERT INTO Supplier (supplier_name, contact_name, phone, email, address, city, country) VALUES
('TechSource Ltd.', 'Hanzala Baloch', '03234567890', 'hanala@techsource.com', '11 lyari ', 'Karachi', 'Pak'),
('HomePro Supplies', 'Sohaib Ahmed', '03345678901', 'sohaib@homepro.com', '78 Baker St', 'Lahore', 'Pak'),
('StyleWorld', 'Prithvi Raj', '03456789012', 'raj@styleworld.com', '22 Fashion Rd', 'Umer COTT', 'Pak'),
('SportsHub', 'Kabir Khan', '03567890123', 'kabira@sportshub.com', '89 defence road', 'Karachi', 'Pak'),
('BeautyCo', 'Uzair Baloch', '03678901234', 'Uzair@beautyco.com', '11 taleem chok ', 'Turbat', 'Pak');

-- ===============================================
-- TABLE: Inventory
-- ===============================================
CREATE TABLE Inventory (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    supplier_id INT,
    unit_price DECIMAL(10,2),
    quantity_in_stock INT,
    reorder_level INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);

INSERT INTO Inventory (product_name, category_id, supplier_id, unit_price, quantity_in_stock, reorder_level) VALUES
('Smartphone X', 1, 1, 699.99, 150, 30),
('Microwave Oven', 2, 2, 120.00, 60, 10),
('Men T-Shirt', 3, 3, 25.50, 200, 50),
('Football', 4, 4, 35.00, 100, 20),
('Lipstick', 5, 5, 15.75, 250, 40);

-- ===============================================
-- TABLE: Customer
-- ===============================================
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

INSERT INTO Customer (first_name, last_name, email, phone, address, city, country) VALUES
('haris', 'Baloch', 'haris.j@gmail.com', '03231231234', '23 navel St', 'Karachi', 'Pak'),
('Khalil', 'Murad', 'Khalil.w@gmail.com', '03342342345', '56 sain rd', 'Hyderabad', 'Pak'),
('Tanveer', 'Nizar', 'tanver.m@gmail.com', '03453453456', '89 Rose road', 'Turbat', 'Pak'),
('Mudabbir', 'Wasay', 'mudabb.l@gmail.com', '03564564567', '12 Elm Rd', 'Lahore', 'Pak'),
('Sagheer', 'Saleh', 'sagheer.c@gmail.com', '03675675678', '34 Baloch St', 'Gwadar', 'Pak');

-- ===============================================
-- TABLE: OrderMethod
-- ===============================================
CREATE TABLE OrderMethod (
    order_method_id INT AUTO_INCREMENT PRIMARY KEY,
    method_name VARCHAR(50) NOT NULL,
    description VARCHAR(255)
);

INSERT INTO OrderMethod (method_name, description) VALUES
('Online', 'Orders placed via website or app'),
('In-store', 'Direct purchase from store'),
('Phone', 'Order placed via phone call'),
('Email', 'Order made through email communication');

-- ===============================================
-- TABLE: Sales
-- ===============================================
CREATE TABLE Sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_method_id INT,
    quantity INT,
    sale_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES Inventory(product_id),
    FOREIGN KEY (order_method_id) REFERENCES OrderMethod(order_method_id)
);

INSERT INTO Sales (customer_id, product_id, order_method_id, quantity, sale_date, total_amount) VALUES
(1, 1, 1, 1, '2025-11-10', 699.99),
(2, 2, 2, 1, '2025-11-09', 120.00),
(3, 3, 1, 2, '2025-11-08', 51.00),
(4, 4, 3, 3, '2025-11-07', 105.00),
(5, 5, 1, 2, '2025-11-06', 31.50);

