-- ============================================
-- Step 1: Create salesdb database
-- ============================================
CREATE DATABASE IF NOT EXISTS salesdb;
USE salesdb;

-- ============================================
-- Step 2: Create tables
-- ============================================

-- Payments table
CREATE TABLE IF NOT EXISTS payments (
    customerNumber INT,
    checkNumber VARCHAR(20),
    paymentDate DATE,
    amount DECIMAL(10,2)
);

-- Customers table
CREATE TABLE IF NOT EXISTS customers (
    customerNumber INT,
    customerName VARCHAR(100),
    country VARCHAR(50),
    creditLimit DECIMAL(10,2)
);

-- Order Details table
CREATE TABLE IF NOT EXISTS orderdetails (
    orderNumber INT,
    productCode VARCHAR(20),
    quantityOrdered INT,
    priceEach DECIMAL(10,2)
);

-- ============================================
-- Step 3: Optional: Insert sample data for testing
-- ============================================

-- Sample customers
INSERT INTO customers (customerNumber, customerName, country, creditLimit) VALUES
(103, 'Atelier Graphique', 'France', 21000.00),
(112, 'Signal Gift Stores', 'USA', 15000.00),
(114, 'Australian Collectors', 'Australia', 17000.00),
(119, 'La Rochelle Gifts', 'France', 25000.00),
(121, 'Baane Mini Imports', 'Norway', 30000.00);

-- Sample payments
INSERT INTO payments (customerNumber, checkNumber, paymentDate, amount) VALUES
(103, 'HQ336', '2025-08-20', 1500.00),
(103, 'HQ336', '2025-08-20', 2000.00),
(112, 'CK592', '2025-08-22', 500.00),
(114, 'CK999', '2025-08-23', 2200.00),
(119, 'CK777', '2025-08-25', 3000.00),
(119, 'CK777', '2025-08-25', 1200.00),
(121, 'CK888', '2025-08-26', 4500.00);

-- Sample order details
INSERT INTO orderdetails (orderNumber, productCode, quantityOrdered, priceEach) VALUES
(10100, 'S10_1678', 30, 95.70),
(10100, 'S10_1949', 50, 55.09),
(10101, 'S12_1099', 22, 76.25),
(10102, 'S10_1678', 15, 95.70),
(10103, 'S10_2016', 40, 81.35),
(10103, 'S18_2238', 25, 140.00);
