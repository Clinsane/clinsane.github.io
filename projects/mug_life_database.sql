-- Mug Life Relational Database Schema & Balanced Dataset
-- 8 Branches across Metro Manila and Rizal
-- 24 Employees (3 per branch)
-- 80 Customers (10 per branch)
-- 16 Products (4 per category: Hot Coffee, Iced Coffee, Tea, Pastry)
-- 48 Orders (6 per branch, distributed across employees and customers, including walk-in orders)
-- 96 OrderDetails rows (2 line items per order, matching exact unit_price_at_sale)

DROP DATABASE IF EXISTS mug_life;
CREATE DATABASE mug_life
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE mug_life;

-- 1. Branches
CREATE TABLE Branches (
    branch_id INT NOT NULL AUTO_INCREMENT,
    branch_name VARCHAR(100) NOT NULL,
    street_address VARCHAR(150) NOT NULL,
    city VARCHAR(60) NOT NULL,
    contact_number VARCHAR(20) NOT NULL,
    opening_date DATE NOT NULL,
    PRIMARY KEY (branch_id),
    UNIQUE KEY uq_branch_name (branch_name)
);

-- 2. Employees
CREATE TABLE Employees (
    employee_id INT NOT NULL AUTO_INCREMENT,
    branch_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    job_role VARCHAR(40) NOT NULL,
    email VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (employee_id),
    UNIQUE KEY uq_employee_email (email),
    CONSTRAINT fk_employees_branch
        FOREIGN KEY (branch_id) REFERENCES Branches (branch_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 3. Customers
CREATE TABLE Customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NULL,
    phone_number VARCHAR(20) NOT NULL,
    loyalty_points INT NOT NULL DEFAULT 0,
    date_joined DATE NOT NULL,
    PRIMARY KEY (customer_id),
    UNIQUE KEY uq_customer_email (email),
    UNIQUE KEY uq_customer_phone (phone_number)
);

-- 4. Products
CREATE TABLE Products (
    product_id INT NOT NULL AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    size_label VARCHAR(20) NOT NULL,
    current_price DECIMAL(10,2) NOT NULL,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (product_id)
);

-- 5. Orders
CREATE TABLE Orders (
    order_id INT NOT NULL AUTO_INCREMENT,
    branch_id INT NOT NULL,
    employee_id INT NOT NULL,
    customer_id INT NULL,
    order_datetime DATETIME NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_branch
        FOREIGN KEY (branch_id) REFERENCES Branches (branch_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orders_employee
        FOREIGN KEY (employee_id) REFERENCES Employees (employee_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES Customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- 6. OrderDetails
CREATE TABLE OrderDetails (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price_at_sale DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_orderdetails_order
        FOREIGN KEY (order_id) REFERENCES Orders (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orderdetails_product
        FOREIGN KEY (product_id) REFERENCES Products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =========================================================
-- 1. INSERT 8 BRANCHES (Metro Manila & Rizal)
-- =========================================================
INSERT INTO Branches (branch_name, street_address, city, contact_number, opening_date) VALUES
('Mug Life Kapitolyo', '24 East Capitol Drive', 'Pasig', '02-8631-4410', '2023-03-15'),
('Mug Life Ortigas', '18 Emerald Avenue', 'Pasig', '02-8635-9021', '2023-08-10'),
('Mug Life Poblacion', '5672 General Luna Street', 'Makati', '02-8890-1124', '2024-01-20'),
('Mug Life BGC High Street', '28th Street, Bonifacio Global City', 'Taguig', '02-8812-3045', '2024-04-12'),
('Mug Life Maginhawa', '74 Maginhawa Street, Teachers Village', 'Quezon City', '02-8921-5519', '2024-07-08'),
('Mug Life Ermita', '1142 Taft Avenue', 'Manila', '02-8524-6638', '2024-10-15'),
('Mug Life Cainta', '88 Ortigas Avenue Extension', 'Cainta', '02-8655-4190', '2025-01-18'),
('Mug Life Taytay', '15 Rizal Avenue', 'Taytay', '02-8661-2834', '2025-04-22');

-- =========================================================
-- 2. INSERT 24 EMPLOYEES (3 per branch: branch_id 1..8)
-- =========================================================
INSERT INTO Employees (branch_id, first_name, last_name, job_role, email, hire_date, is_active) VALUES
-- Branch 1: Kapitolyo (employee_id 1..3)
(1, 'Marco', 'Santos', 'Branch Manager', 'marco.santos@muglife.ph', '2023-03-01', TRUE),
(1, 'Bea', 'Reyes', 'Cashier', 'bea.reyes@muglife.ph', '2023-03-10', TRUE),
(1, 'Carlo', 'Cruz', 'Barista', 'carlo.cruz@muglife.ph', '2023-04-02', TRUE),
-- Branch 2: Ortigas (employee_id 4..6)
(2, 'Angela', 'Mendoza', 'Branch Manager', 'angela.mendoza@muglife.ph', '2023-08-01', TRUE),
(2, 'Dan', 'Bautista', 'Cashier', 'dan.bautista@muglife.ph', '2023-08-05', TRUE),
(2, 'Trisha', 'Lim', 'Barista', 'trisha.lim@muglife.ph', '2023-09-01', TRUE),
-- Branch 3: Poblacion (employee_id 7..9)
(3, 'Rafael', 'Tan', 'Branch Manager', 'rafael.tan@muglife.ph', '2024-01-05', TRUE),
(3, 'Chloe', 'Gomez', 'Cashier', 'chloe.gomez@muglife.ph', '2024-01-12', TRUE),
(3, 'Paolo', 'Aquino', 'Barista', 'paolo.aquino@muglife.ph', '2024-02-01', TRUE),
-- Branch 4: BGC High Street (employee_id 10..12)
(4, 'Bianca', 'Navarro', 'Branch Manager', 'bianca.navarro@muglife.ph', '2024-03-25', TRUE),
(4, 'Sofia', 'Torres', 'Cashier', 'sofia.torres@muglife.ph', '2024-04-01', TRUE),
(4, 'Liam', 'Villanueva', 'Barista', 'liam.villanueva@muglife.ph', '2024-04-10', TRUE),
-- Branch 5: Maginhawa (employee_id 13..15)
(5, 'Noah', 'Soriano', 'Branch Manager', 'noah.soriano@muglife.ph', '2024-06-20', TRUE),
(5, 'Hannah', 'Diaz', 'Cashier', 'hannah.diaz@muglife.ph', '2024-07-01', TRUE),
(5, 'Ethan', 'Ramos', 'Barista', 'ethan.ramos@muglife.ph', '2024-07-05', TRUE),
-- Branch 6: Ermita (employee_id 16..18)
(6, 'Camille', 'Flores', 'Branch Manager', 'camille.flores@muglife.ph', '2024-10-01', TRUE),
(6, 'Gabriel', 'Castillo', 'Cashier', 'gabriel.castillo@muglife.ph', '2024-10-08', TRUE),
(6, 'Isabelle', 'Rivera', 'Barista', 'isabelle.rivera@muglife.ph', '2024-10-12', TRUE),
-- Branch 7: Cainta (employee_id 19..21)
(7, 'Nathan', 'Mercado', 'Branch Manager', 'nathan.mercado@muglife.ph', '2025-01-05', TRUE),
(7, 'Clarisse', 'Valdez', 'Cashier', 'clarisse.valdez@muglife.ph', '2025-01-10', TRUE),
(7, 'Julian', 'Del Rosario', 'Barista', 'julian.delrosario@muglife.ph', '2025-01-15', TRUE),
-- Branch 8: Taytay (employee_id 22..24)
(8, 'Mikaela', 'Domingo', 'Branch Manager', 'mikaela.domingo@muglife.ph', '2025-04-01', TRUE),
(8, 'Lucas', 'Sandoval', 'Cashier', 'lucas.sandoval@muglife.ph', '2025-04-10', TRUE),
(8, 'Zoe', 'Alvarez', 'Barista', 'zoe.alvarez@muglife.ph', '2025-04-15', TRUE);

-- =========================================================
-- 3. INSERT 80 CUSTOMERS (10 per branch)
-- =========================================================
INSERT INTO Customers (first_name, last_name, email, phone_number, loyalty_points, date_joined) VALUES
-- Group 1 (Branch 1 - Kapitolyo: customer_id 1..10)
('Alyssa', 'Cruz', 'alyssa.cruz1@example.com', '0917-501-0001', 120, '2024-01-10'),
('Kevin', 'Tan', 'kevin.tan1@example.com', '0917-501-0002', 85, '2024-01-15'),
('Tricia', 'Gomez', NULL, '0917-501-0003', 60, '2024-02-01'),
('Jerome', 'Santos', 'jerome.santos1@example.com', '0917-501-0004', 145, '2024-02-14'),
('Patricia', 'Reyes', 'patricia.reyes1@example.com', '0917-501-0005', 40, '2024-03-03'),
('Adrian', 'Mendoza', NULL, '0917-501-0006', 95, '2024-03-19'),
('Katrina', 'Bautista', 'katrina.bautista1@example.com', '0917-501-0007', 175, '2024-04-05'),
('Dominic', 'Lim', 'dominic.lim1@example.com', '0917-501-0008', 30, '2024-04-22'),
('Denise', 'Aquino', NULL, '0917-501-0009', 110, '2024-05-11'),
('Victor', 'Navarro', 'victor.navarro1@example.com', '0917-501-0010', 65, '2024-05-27'),

-- Group 2 (Branch 2 - Ortigas: customer_id 11..20)
('Nicole', 'Torres', 'nicole.torres2@example.com', '0917-502-0011', 190, '2024-01-18'),
('Bryan', 'Villanueva', 'bryan.villanueva2@example.com', '0917-502-0012', 55, '2024-02-04'),
('Celine', 'Soriano', NULL, '0917-502-0013', 130, '2024-02-20'),
('Kenneth', 'Diaz', 'kenneth.diaz2@example.com', '0917-502-0014', 75, '2024-03-09'),
('Rhea', 'Ramos', 'rhea.ramos2@example.com', '0917-502-0015', 160, '2024-03-25'),
('Mark', 'Flores', NULL, '0917-502-0016', 45, '2024-04-12'),
('Janelle', 'Castillo', 'janelle.castillo2@example.com', '0917-502-0017', 210, '2024-04-28'),
('Christian', 'Rivera', 'christian.rivera2@example.com', '0917-502-0018', 80, '2024-05-14'),
('Veronica', 'Mercado', NULL, '0917-502-0019', 105, '2024-05-30'),
('Joshua', 'Valdez', 'joshua.valdez2@example.com', '0917-502-0020', 125, '2024-06-15'),

-- Group 3 (Branch 3 - Poblacion: customer_id 21..30)
('Samantha', 'Del Rosario', 'samantha.delrosario3@example.com', '0917-503-0021', 140, '2024-02-02'),
('Patrick', 'Domingo', 'patrick.domingo3@example.com', '0917-503-0022', 70, '2024-02-18'),
('Bianca', 'Sandoval', NULL, '0917-503-0023', 115, '2024-03-05'),
('Angelo', 'Alvarez', 'angelo.alvarez3@example.com', '0917-503-0024', 90, '2024-03-21'),
('Francesca', 'Cruz', 'francesca.cruz3@example.com', '0917-503-0025', 185, '2024-04-07'),
('Miguel', 'Tan', NULL, '0917-503-0026', 50, '2024-04-24'),
('Diana', 'Gomez', 'diana.gomez3@example.com', '0917-503-0027', 155, '2024-05-10'),
('Aldrin', 'Santos', 'aldrin.santos3@example.com', '0917-503-0028', 65, '2024-05-26'),
('Maureen', 'Reyes', NULL, '0917-503-0029', 135, '2024-06-11'),
('Carlo', 'Mendoza', 'carlo.mendoza3@example.com', '0917-503-0030', 100, '2024-06-27'),

-- Group 4 (Branch 4 - BGC High Street: customer_id 31..40)
('Carmela', 'Bautista', 'carmela.bautista4@example.com', '0917-504-0031', 220, '2024-04-14'),
('Aaron', 'Lim', 'aaron.lim4@example.com', '0917-504-0032', 85, '2024-04-30'),
('Gail', 'Aquino', NULL, '0917-504-0033', 110, '2024-05-16'),
('Lawrence', 'Navarro', 'lawrence.navarro4@example.com', '0917-504-0034', 150, '2024-06-02'),
('Clarissa', 'Torres', 'clarissa.torres4@example.com', '0917-504-0035', 75, '2024-06-18'),
('Ramon', 'Villanueva', NULL, '0917-504-0036', 95, '2024-07-04'),
('Erika', 'Soriano', 'erika.soriano4@example.com', '0917-504-0037', 170, '2024-07-20'),
('Martin', 'Diaz', 'martin.diaz4@example.com', '0917-504-0038', 60, '2024-08-05'),
('Joyce', 'Ramos', NULL, '0917-504-0039', 130, '2024-08-21'),
('Cedric', 'Flores', 'cedric.flores4@example.com', '0917-504-0040', 145, '2024-09-06'),

-- Group 5 (Branch 5 - Maginhawa: customer_id 41..50)
('Bea', 'Castillo', 'bea.castillo5@example.com', '0917-505-0041', 165, '2024-07-10'),
('Kenneth', 'Rivera', 'kenneth.rivera5@example.com', '0917-505-0042', 50, '2024-07-26'),
('Marjorie', 'Mercado', NULL, '0917-505-0043', 120, '2024-08-11'),
('Vincent', 'Valdez', 'vincent.valdez5@example.com', '0917-505-0044', 90, '2024-08-27'),
('Kristine', 'Del Rosario', 'kristine.delrosario5@example.com', '0917-505-0045', 180, '2024-09-12'),
('Jayson', 'Domingo', NULL, '0917-505-0046', 40, '2024-09-28'),
('Alina', 'Sandoval', 'alina.sandoval5@example.com', '0917-505-0047', 140, '2024-10-14'),
('Raymond', 'Alvarez', 'raymond.alvarez5@example.com', '0917-505-0048', 70, '2024-10-30'),
('Sabrina', 'Cruz', NULL, '0917-505-0049', 110, '2024-11-15'),
('Ivan', 'Tan', 'ivan.tan5@example.com', '0917-505-0050', 85, '2024-12-01'),

-- Group 6 (Branch 6 - Ermita: customer_id 51..60)
('Leah', 'Gomez', 'leah.gomez6@example.com', '0917-506-0051', 155, '2024-10-18'),
('Dennis', 'Santos', 'dennis.santos6@example.com', '0917-506-0052', 65, '2024-11-03'),
('Daphne', 'Reyes', NULL, '0917-506-0053', 100, '2024-11-19'),
('Jomar', 'Mendoza', 'jomar.mendoza6@example.com', '0917-506-0054', 125, '2024-12-05'),
('Cathy', 'Bautista', 'cathy.bautista6@example.com', '0917-506-0055', 80, '2024-12-21'),
('Lester', 'Lim', NULL, '0917-506-0056', 55, '2025-01-06'),
('Mylene', 'Aquino', 'mylene.aquino6@example.com', '0917-506-0057', 175, '2025-01-22'),
('Rodel', 'Navarro', 'rodel.navarro6@example.com', '0917-506-0058', 95, '2025-02-07'),
('Sheila', 'Torres', NULL, '0917-506-0059', 115, '2025-02-23'),
('Gilbert', 'Villanueva', 'gilbert.villanueva6@example.com', '0917-506-0060', 70, '2025-03-11'),

-- Group 7 (Branch 7 - Cainta: customer_id 61..70)
('Aileen', 'Soriano', 'aileen.soriano7@example.com', '0917-507-0061', 145, '2025-01-20'),
('Nelson', 'Diaz', 'nelson.diaz7@example.com', '0917-507-0062', 60, '2025-02-05'),
('Charlene', 'Ramos', NULL, '0917-507-0063', 105, '2025-02-21'),
('Darwin', 'Flores', 'darwin.flores7@example.com', '0917-507-0064', 130, '2025-03-09'),
('Rowena', 'Castillo', 'rowena.castillo7@example.com', '0917-507-0065', 85, '2025-03-25'),
('marvin', 'Rivera', NULL, '0917-507-0066', 45, '2025-04-10'),
('Krizia', 'Mercado', 'krizia.mercado7@example.com', '0917-507-0067', 160, '2025-04-26'),
('Allan', 'Valdez', 'allan.valdez7@example.com', '0917-507-0068', 75, '2025-05-12'),
('Glenda', 'Del Rosario', NULL, '0917-507-0069', 120, '2025-05-28'),
('Renz', 'Domingo', 'renz.domingo7@example.com', '0917-507-0070', 90, '2025-06-13'),

-- Group 8 (Branch 8 - Taytay: customer_id 71..80)
('Jessa', 'Sandoval', 'jessa.sandoval8@example.com', '0917-508-0071', 150, '2025-04-25'),
('Lloyd', 'Alvarez', 'lloyd.alvarez8@example.com', '0917-508-0072', 55, '2025-05-11'),
('Czarina', 'Cruz', NULL, '0917-508-0073', 110, '2025-05-27'),
('Reggie', 'Tan', 'reggie.tan8@example.com', '0917-508-0074', 135, '2025-06-12'),
('Marisol', 'Gomez', 'marisol.gomez8@example.com', '0917-508-0075', 80, '2025-06-28'),
('Gino', 'Santos', NULL, '0917-508-0076', 50, '2025-07-14'),
('Kyla', 'Reyes', 'kyla.reyes8@example.com', '0917-508-0077', 170, '2025-07-30'),
('Bong', 'Mendoza', 'bong.mendoza8@example.com', '0917-508-0078', 65, '2025-08-15'),
('Tessa', 'Bautista', NULL, '0917-508-0079', 125, '2025-08-31'),
('Daryl', 'Lim', 'daryl.lim8@example.com', '0917-508-0080', 95, '2025-09-16');

-- Fix capitalization on customer_id 66
UPDATE Customers SET first_name = 'Marvin' WHERE customer_id = 66;

-- =========================================================
-- 4. INSERT 16 PRODUCTS (4 per category: product_id 1..16)
-- =========================================================
INSERT INTO Products (product_name, category, size_label, current_price, is_available) VALUES
('Classic Espresso', 'Hot Coffee', 'Regular', 110.00, TRUE),
('Caffe Americano Hot', 'Hot Coffee', 'Regular', 120.00, TRUE),
('Caramel Macchiato Hot', 'Hot Coffee', 'Regular', 155.00, TRUE),
('Hazelnut Latte Hot', 'Hot Coffee', 'Regular', 150.00, TRUE),
('Spanish Latte Iced', 'Iced Coffee', 'Large', 165.00, TRUE),
('Cold Brew Black', 'Iced Coffee', 'Large', 145.00, TRUE),
('Sea Salt Latte Iced', 'Iced Coffee', 'Large', 170.00, TRUE),
('Mocha Freeze', 'Iced Coffee', 'Large', 175.00, TRUE),
('Matcha Cloud', 'Tea', 'Large', 175.00, TRUE),
('Hojicha Latte', 'Tea', 'Large', 160.00, TRUE),
('Peach Jasmine Tea', 'Tea', 'Regular', 135.00, TRUE),
('Chamomile Honey Tea', 'Tea', 'Regular', 130.00, TRUE),
('Butter Croissant', 'Pastry', 'Standard', 110.00, TRUE),
('Blueberry Muffin', 'Pastry', 'Standard', 105.00, TRUE),
('Dark Chocolate Cookie', 'Pastry', 'Standard', 95.00, TRUE),
('Cinnamon Roll', 'Pastry', 'Standard', 125.00, TRUE);

-- =========================================================
-- 5. INSERT 48 ORDERS (6 per branch, balanced across staff & customers)
-- Order IDs will be 1..48
-- =========================================================
INSERT INTO Orders (branch_id, employee_id, customer_id, order_datetime, payment_method, order_status) VALUES
-- Branch 1 (Kapitolyo): employees 1..3, customers 1..10 (orders 1..6)
(1, 2, 1, '2026-11-29 08:10:00', 'GCash', 'Completed'),
(1, 2, 2, '2026-11-29 08:25:00', 'Cash', 'Completed'),
(1, 3, NULL, '2026-11-29 08:45:00', 'Maya', 'Completed'),
(1, 2, 3, '2026-11-29 09:10:00', 'Credit/Debit Card', 'Completed'),
(1, 1, 4, '2026-11-29 09:30:00', 'GCash', 'Voided'),
(1, 3, 5, '2026-11-29 10:00:00', 'Cash', 'Completed'),

-- Branch 2 (Ortigas): employees 4..6, customers 11..20 (orders 7..12)
(2, 5, 11, '2026-11-29 08:15:00', 'Credit/Debit Card', 'Completed'),
(2, 5, 12, '2026-11-29 08:35:00', 'GCash', 'Completed'),
(2, 6, NULL, '2026-11-29 08:55:00', 'Cash', 'Completed'),
(2, 5, 13, '2026-11-29 09:20:00', 'Maya', 'Completed'),
(2, 4, 14, '2026-11-29 09:40:00', 'GCash', 'Completed'),
(2, 6, 15, '2026-11-29 10:05:00', 'Credit/Debit Card', 'Refunded'),

-- Branch 3 (Poblacion): employees 7..9, customers 21..30 (orders 13..18)
(3, 8, 21, '2026-11-29 08:20:00', 'Maya', 'Completed'),
(3, 8, 22, '2026-11-29 08:40:00', 'Cash', 'Completed'),
(3, 9, NULL, '2026-11-29 09:00:00', 'GCash', 'Completed'),
(3, 8, 23, '2026-11-29 09:25:00', 'Credit/Debit Card', 'Completed'),
(3, 7, 24, '2026-11-29 09:50:00', 'Cash', 'Completed'),
(3, 9, 25, '2026-11-29 10:15:00', 'GCash', 'Completed'),

-- Branch 4 (BGC High Street): employees 10..12, customers 31..40 (orders 19..24)
(4, 11, 31, '2026-11-29 08:05:00', 'Credit/Debit Card', 'Completed'),
(4, 11, 32, '2026-11-29 08:30:00', 'GCash', 'Completed'),
(4, 12, NULL, '2026-11-29 08:50:00', 'Maya', 'Completed'),
(4, 11, 33, '2026-11-29 09:15:00', 'Credit/Debit Card', 'Completed'),
(4, 10, 34, '2026-11-29 09:35:00', 'Cash', 'Completed'),
(4, 12, 35, '2026-11-29 10:20:00', 'GCash', 'Completed'),

-- Branch 5 (Maginhawa): employees 13..15, customers 41..50 (orders 25..30)
(5, 14, 41, '2026-11-29 08:25:00', 'GCash', 'Completed'),
(5, 14, 42, '2026-11-29 08:45:00', 'Cash', 'Completed'),
(5, 15, NULL, '2026-11-29 09:05:00', 'Maya', 'Completed'),
(5, 14, 43, '2026-11-29 09:30:00', 'GCash', 'Completed'),
(5, 13, 44, '2026-11-29 09:55:00', 'Cash', 'Voided'),
(5, 15, 45, '2026-11-29 10:12:00', 'Credit/Debit Card', 'Completed'),

-- Branch 6 (Ermita): employees 16..18, customers 51..60 (orders 31..36)
(6, 17, 51, '2026-11-29 08:12:00', 'Cash', 'Completed'),
(6, 17, 52, '2026-11-29 08:38:00', 'GCash', 'Completed'),
(6, 18, NULL, '2026-11-29 09:02:00', 'Cash', 'Completed'),
(6, 17, 53, '2026-11-29 09:28:00', 'Maya', 'Completed'),
(6, 16, 54, '2026-11-29 09:48:00', 'GCash', 'Completed'),
(6, 18, 55, '2026-11-29 10:08:00', 'Cash', 'Completed'),

-- Branch 7 (Cainta): employees 19..21, customers 61..70 (orders 37..42)
(7, 20, 61, '2026-11-29 08:18:00', 'GCash', 'Completed'),
(7, 20, 62, '2026-11-29 08:42:00', 'Cash', 'Completed'),
(7, 21, NULL, '2026-11-29 09:08:00', 'Maya', 'Completed'),
(7, 20, 63, '2026-11-29 09:32:00', 'GCash', 'Completed'),
(7, 19, 64, '2026-11-29 09:52:00', 'Cash', 'Completed'),
(7, 21, 65, '2026-11-29 10:18:00', 'Credit/Debit Card', 'Completed'),

-- Branch 8 (Taytay): employees 22..24, customers 71..80 (orders 43..48)
(8, 23, 71, '2026-11-29 08:22:00', 'Maya', 'Completed'),
(8, 23, 72, '2026-11-29 08:48:00', 'Cash', 'Completed'),
(8, 24, NULL, '2026-11-29 09:12:00', 'GCash', 'Completed'),
(8, 23, 73, '2026-11-29 09:38:00', 'Cash', 'Completed'),
(8, 22, 74, '2026-11-29 09:58:00', 'Maya', 'Completed'),
(8, 24, 75, '2026-11-29 10:25:00', 'GCash', 'Completed');

-- =========================================================
-- 6. INSERT 96 ORDER DETAILS (2 line items per order across orders 1..48)
-- Product prices reference:
-- 1: 110.00, 2: 120.00, 3: 155.00, 4: 150.00,
-- 5: 165.00, 6: 145.00, 7: 170.00, 8: 175.00,
-- 9: 175.00, 10: 160.00, 11: 135.00, 12: 130.00,
-- 13: 110.00, 14: 105.00, 15: 95.00, 16: 125.00
-- =========================================================
INSERT INTO OrderDetails (order_id, product_id, quantity, unit_price_at_sale) VALUES
-- Order 1
(1, 5, 1, 165.00), (1, 13, 1, 110.00),
-- Order 2
(2, 2, 2, 120.00), (2, 14, 1, 105.00),
-- Order 3
(3, 9, 1, 175.00), (3, 15, 2, 95.00),
-- Order 4
(4, 3, 1, 155.00), (4, 16, 1, 125.00),
-- Order 5
(5, 6, 1, 145.00), (5, 13, 1, 110.00),
-- Order 6
(6, 1, 2, 110.00), (6, 11, 1, 135.00),

-- Order 7
(7, 7, 1, 170.00), (7, 14, 1, 105.00),
-- Order 8
(8, 4, 1, 150.00), (8, 15, 1, 95.00),
-- Order 9
(9, 5, 2, 165.00), (9, 16, 1, 125.00),
-- Order 10
(10, 10, 1, 160.00), (10, 13, 2, 110.00),
-- Order 11
(11, 2, 1, 120.00), (11, 12, 1, 130.00),
-- Order 12
(12, 8, 1, 175.00), (12, 14, 1, 105.00),

-- Order 13
(13, 5, 1, 165.00), (13, 15, 1, 95.00),
-- Order 14
(14, 1, 1, 110.00), (14, 13, 1, 110.00),
-- Order 15
(15, 6, 2, 145.00), (15, 14, 1, 105.00),
-- Order 16
(16, 9, 1, 175.00), (16, 16, 1, 125.00),
-- Order 17
(17, 3, 1, 155.00), (17, 15, 2, 95.00),
-- Order 18
(18, 7, 1, 170.00), (18, 11, 1, 135.00),

-- Order 19
(19, 5, 2, 165.00), (19, 13, 2, 110.00),
-- Order 20
(20, 8, 1, 175.00), (20, 16, 1, 125.00),
-- Order 21
(21, 2, 1, 120.00), (21, 14, 1, 105.00),
-- Order 22
(22, 10, 1, 160.00), (22, 15, 1, 95.00),
-- Order 23
(23, 4, 2, 150.00), (23, 12, 1, 130.00),
-- Order 24
(24, 6, 1, 145.00), (24, 13, 1, 110.00),

-- Order 25
(25, 9, 1, 175.00), (25, 14, 2, 105.00),
-- Order 26
(26, 1, 1, 110.00), (26, 15, 1, 95.00),
-- Order 27
(27, 5, 1, 165.00), (27, 16, 1, 125.00),
-- Order 28
(28, 7, 1, 170.00), (28, 13, 1, 110.00),
-- Order 29
(29, 3, 1, 155.00), (29, 14, 1, 105.00),
-- Order 30
(30, 11, 2, 135.00), (30, 15, 1, 95.00),

-- Order 31
(31, 2, 2, 120.00), (31, 13, 1, 110.00),
-- Order 32
(32, 6, 1, 145.00), (32, 16, 1, 125.00),
-- Order 33
(33, 8, 1, 175.00), (33, 14, 1, 105.00),
-- Order 34
(34, 4, 1, 150.00), (34, 15, 2, 95.00),
-- Order 35
(35, 10, 1, 160.00), (35, 12, 1, 130.00),
-- Order 36
(36, 5, 1, 165.00), (36, 13, 1, 110.00),

-- Order 37
(37, 7, 1, 170.00), (37, 15, 1, 95.00),
-- Order 38
(38, 1, 2, 110.00), (38, 14, 1, 105.00),
-- Order 39
(39, 9, 1, 175.00), (39, 16, 1, 125.00),
-- Order 40
(40, 3, 1, 155.00), (40, 13, 2, 110.00),
-- Order 41
(41, 6, 1, 145.00), (41, 11, 1, 135.00),
-- Order 42
(42, 8, 1, 175.00), (42, 15, 1, 95.00),

-- Order 43
(43, 5, 1, 165.00), (43, 14, 1, 105.00),
-- Order 44
(44, 2, 1, 120.00), (44, 16, 1, 125.00),
-- Order 45
(45, 10, 2, 160.00), (45, 13, 1, 110.00),
-- Order 46
(46, 4, 1, 150.00), (46, 15, 1, 95.00),
-- Order 47
(47, 7, 1, 170.00), (47, 12, 1, 130.00),
-- Order 48
(48, 9, 1, 175.00), (48, 14, 2, 105.00);
