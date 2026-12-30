-- Retail Sales Practice Database
-- Generated for SQL learning and portfolio practice.
-- Currency: INR. Dates span 2025-01-01 through 2026-11-22.
CREATE DATABASE IF NOT EXISTS retail_sales;
USE retail_sales;

-- Drop child tables first so the script can be safely rerun.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    city VARCHAR(50),
    state VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30),
    total_amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    amount_paid DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- 30 customers
INSERT INTO customers (customer_name, gender, city, state, signup_date) VALUES
('Aarav Sharma', 'Male', 'Chennai', 'Tamil Nadu', '2024-01-12'),
('Diya Patel', 'Female', 'Coimbatore', 'Tamil Nadu', '2024-02-03'),
('Rohan Kumar', 'Male', 'Madurai', 'Tamil Nadu', '2024-02-18'),
('Ananya Iyer', 'Female', 'Bengaluru', 'Karnataka', '2024-03-05'),
('Vikram Singh', 'Male', 'Hyderabad', 'Telangana', '2024-03-21'),
('Meera Nair', 'Female', 'Kochi', 'Kerala', '2024-04-02'),
('Arjun Reddy', 'Male', 'Hyderabad', 'Telangana', '2024-04-19'),
('Isha Gupta', 'Female', 'Mumbai', 'Maharashtra', '2024-05-11'),
('Karthik Raj', 'Male', 'Salem', 'Tamil Nadu', '2024-05-29'),
('Priya Menon', 'Female', 'Coimbatore', 'Tamil Nadu', '2024-06-14'),
('Aditya Das', 'Male', 'Kolkata', 'West Bengal', '2024-07-01'),
('Sana Khan', 'Female', 'Pune', 'Maharashtra', '2024-07-17'),
('Nikhil Verma', 'Male', 'Delhi', 'Delhi', '2024-08-04'),
('Kavya Rao', 'Female', 'Bengaluru', 'Karnataka', '2024-08-23'),
('Surya Prakash', 'Male', 'Tiruchirappalli', 'Tamil Nadu', '2024-09-09'),
('Lakshmi Krishnan', 'Female', 'Madurai', 'Tamil Nadu', '2024-09-26'),
('Rahul Bose', 'Male', 'Kochi', 'Kerala', '2024-10-10'),
('Aditi Shah', 'Female', 'Ahmedabad', 'Gujarat', '2024-10-28'),
('Manoj Babu', 'Male', 'Chennai', 'Tamil Nadu', '2024-11-13'),
('Nandini S', 'Female', 'Mysuru', 'Karnataka', '2024-12-02'),
('Harish Kumar', 'Male', 'Erode', 'Tamil Nadu', '2025-01-08'),
('Pooja Jain', 'Female', 'Jaipur', 'Rajasthan', '2025-01-24'),
('Sanjay Mohan', 'Male', 'Thanjavur', 'Tamil Nadu', '2025-02-09'),
('Keerthana V', 'Female', 'Tirunelveli', 'Tamil Nadu', '2025-02-26'),
('Deepak Yadav', 'Male', 'Lucknow', 'Uttar Pradesh', '2025-03-15'),
('Mithila Roy', 'Female', 'Bhubaneswar', 'Odisha', '2025-04-01'),
('Gokul Anand', 'Male', 'Dindigul', 'Tamil Nadu', '2025-04-18'),
('Ritika Paul', 'Female', 'Guwahati', 'Assam', '2025-05-06'),
('Pranav Joshi', 'Male', 'Nagpur', 'Maharashtra', '2025-05-22'),
('Sowmya R', 'Female', 'Vellore', 'Tamil Nadu', '2025-06-10');

-- 20 products
INSERT INTO products (product_name, category, price) VALUES
('Wireless Mouse', 'Electronics', 699.00),
('Bluetooth Headphones', 'Electronics', 1999.00),
('USB-C Cable', 'Electronics', 299.00),
('Laptop Stand', 'Electronics', 1199.00),
('Water Bottle', 'Home & Kitchen', 499.00),
('Coffee Mug', 'Home & Kitchen', 249.00),
('Bedsheet Set', 'Home & Kitchen', 1499.00),
('Desk Lamp', 'Home & Kitchen', 899.00),
('Running Shoes', 'Fashion', 2499.00),
('Cotton T-Shirt', 'Fashion', 599.00),
('Denim Jeans', 'Fashion', 1799.00),
('Backpack', 'Fashion', 1299.00),
('Face Wash', 'Beauty', 349.00),
('Sunscreen SPF50', 'Beauty', 599.00),
('Shampoo', 'Beauty', 425.00),
('Notebook Pack', 'Books & Stationery', 199.00),
('Ball Pen Set', 'Books & Stationery', 149.00),
('Fiction Novel', 'Books & Stationery', 399.00),
('Yoga Mat', 'Sports', 999.00),
('Cricket Bat', 'Sports', 1899.00);

-- 80 orders
INSERT INTO orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
(1001, 21, '2025-04-25', 'Delivered', 6093.00),
(1002, 3, '2026-08-28', 'Delivered', 299.00),
(1003, 20, '2025-01-28', 'Delivered', 8570.00),
(1004, 7, '2025-12-11', 'Delivered', 14591.00),
(1005, 3, '2026-07-20', 'Delivered', 5795.00),
(1006, 28, '2025-08-27', 'Shipped', 7894.00),
(1007, 21, '2025-06-25', 'Delivered', 1348.00),
(1008, 18, '2025-08-13', 'Delivered', 899.00),
(1009, 9, '2025-03-09', 'Delivered', 5244.00),
(1010, 8, '2026-07-29', 'Delivered', 5543.00),
(1011, 5, '2026-10-05', 'Delivered', 8140.00),
(1012, 22, '2025-04-28', 'Delivered', 5995.00),
(1013, 29, '2025-09-27', 'Returned', 2845.00),
(1014, 20, '2025-07-23', 'Delivered', 846.00),
(1015, 1, '2025-04-25', 'Cancelled', 6595.00),
(1016, 25, '2026-06-30', 'Delivered', 997.00),
(1017, 14, '2025-08-05', 'Cancelled', 2844.00),
(1018, 15, '2025-05-04', 'Delivered', 1799.00),
(1019, 8, '2026-08-26', 'Delivered', 1999.00),
(1020, 28, '2025-12-05', 'Delivered', 3096.00),
(1021, 30, '2026-08-08', 'Delivered', 798.00),
(1022, 14, '2025-12-29', 'Delivered', 10643.00),
(1023, 18, '2026-04-05', 'Delivered', 2924.00),
(1024, 4, '2025-02-21', 'Delivered', 299.00),
(1025, 16, '2026-05-08', 'Delivered', 6592.00),
(1026, 24, '2026-07-24', 'Delivered', 9790.00),
(1027, 11, '2025-02-28', 'Delivered', 4594.00),
(1028, 22, '2025-08-29', 'Delivered', 4996.00),
(1029, 19, '2026-08-02', 'Delivered', 7495.00),
(1030, 10, '2026-04-14', 'Delivered', 1398.00),
(1031, 4, '2025-03-17', 'Delivered', 3695.00),
(1032, 27, '2026-07-11', 'Delivered', 798.00),
(1033, 29, '2025-05-18', 'Delivered', 399.00),
(1034, 20, '2025-08-04', 'Delivered', 5296.00),
(1035, 21, '2026-03-10', 'Shipped', 1398.00),
(1036, 24, '2026-03-29', 'Delivered', 5792.00),
(1037, 18, '2025-06-01', 'Delivered', 1198.00),
(1038, 7, '2025-09-13', 'Delivered', 1497.00),
(1039, 6, '2025-12-07', 'Delivered', 5994.00),
(1040, 12, '2025-11-09', 'Shipped', 3396.00),
(1041, 28, '2025-03-13', 'Cancelled', 5042.00),
(1042, 6, '2026-08-18', 'Cancelled', 8793.00),
(1043, 29, '2026-08-14', 'Delivered', 599.00),
(1044, 22, '2026-11-18', 'Delivered', 9890.00),
(1045, 11, '2026-02-17', 'Delivered', 5695.00),
(1046, 29, '2025-06-28', 'Delivered', 2195.00),
(1047, 20, '2026-11-02', 'Delivered', 3420.00),
(1048, 22, '2026-10-11', 'Delivered', 2697.00),
(1049, 26, '2025-07-23', 'Delivered', 1798.00),
(1050, 15, '2026-03-01', 'Processing', 897.00),
(1051, 25, '2026-03-12', 'Delivered', 9792.00),
(1052, 20, '2025-11-21', 'Cancelled', 4394.00),
(1053, 9, '2026-06-18', 'Delivered', 3774.00),
(1054, 9, '2025-12-10', 'Delivered', 499.00),
(1055, 23, '2025-06-06', 'Delivered', 1198.00),
(1056, 15, '2026-03-02', 'Delivered', 6893.00),
(1057, 18, '2026-07-14', 'Delivered', 2196.00),
(1058, 13, '2025-12-11', 'Delivered', 5367.00),
(1059, 21, '2026-03-15', 'Delivered', 8193.00),
(1060, 9, '2026-03-08', 'Delivered', 199.00),
(1061, 2, '2025-12-25', 'Delivered', 1999.00),
(1062, 27, '2025-01-21', 'Delivered', 1696.00),
(1063, 15, '2025-09-20', 'Delivered', 4297.00),
(1064, 1, '2025-11-16', 'Delivered', 8141.00),
(1065, 26, '2026-08-03', 'Delivered', 6093.00),
(1066, 28, '2026-03-07', 'Shipped', 1198.00),
(1067, 5, '2026-03-22', 'Delivered', 5193.00),
(1068, 11, '2025-09-09', 'Shipped', 4998.00),
(1069, 20, '2026-11-16', 'Delivered', 398.00),
(1070, 7, '2025-12-30', 'Delivered', 8595.00),
(1071, 24, '2026-02-21', 'Delivered', 2297.00),
(1072, 8, '2026-02-19', 'Delivered', 7292.00),
(1073, 18, '2025-12-05', 'Delivered', 7993.00),
(1074, 18, '2025-07-09', 'Delivered', 4395.00),
(1075, 10, '2025-01-15', 'Delivered', 8496.00),
(1076, 5, '2026-10-16', 'Shipped', 5193.00),
(1077, 4, '2025-03-08', 'Delivered', 2997.00),
(1078, 5, '2025-06-02', 'Shipped', 6292.00),
(1079, 13, '2026-04-07', 'Processing', 5393.00),
(1080, 21, '2025-08-05', 'Delivered', 249.00);

-- Order line items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1001, 8, 3, 899.00),
(1001, 20, 1, 1899.00),
(1001, 5, 3, 499.00),
(1002, 3, 1, 299.00),
(1003, 8, 1, 899.00),
(1003, 15, 3, 425.00),
(1003, 9, 2, 2499.00),
(1003, 1, 2, 699.00),
(1004, 4, 1, 1199.00),
(1004, 12, 3, 1299.00),
(1004, 19, 2, 999.00),
(1004, 9, 3, 2499.00),
(1005, 19, 1, 999.00),
(1005, 7, 3, 1499.00),
(1005, 3, 1, 299.00),
(1006, 9, 2, 2499.00),
(1006, 15, 2, 425.00),
(1006, 12, 1, 1299.00),
(1006, 6, 3, 249.00),
(1007, 6, 2, 249.00),
(1007, 15, 2, 425.00),
(1008, 8, 1, 899.00),
(1009, 7, 3, 1499.00),
(1009, 16, 2, 199.00),
(1009, 13, 1, 349.00),
(1010, 19, 1, 999.00),
(1010, 13, 3, 349.00),
(1010, 12, 2, 1299.00),
(1010, 8, 1, 899.00),
(1011, 20, 3, 1899.00),
(1011, 3, 2, 299.00),
(1011, 13, 3, 349.00),
(1011, 18, 2, 399.00),
(1012, 11, 2, 1799.00),
(1012, 4, 1, 1199.00),
(1012, 10, 2, 599.00),
(1013, 17, 3, 149.00),
(1013, 4, 2, 1199.00),
(1014, 18, 1, 399.00),
(1014, 17, 3, 149.00),
(1015, 8, 3, 899.00),
(1015, 2, 1, 1999.00),
(1015, 20, 1, 1899.00),
(1016, 16, 1, 199.00),
(1016, 18, 2, 399.00),
(1017, 10, 3, 599.00),
(1017, 13, 3, 349.00),
(1018, 11, 1, 1799.00),
(1019, 2, 1, 1999.00),
(1020, 9, 1, 2499.00),
(1020, 16, 3, 199.00),
(1021, 16, 1, 199.00),
(1021, 14, 1, 599.00),
(1022, 2, 3, 1999.00),
(1022, 4, 2, 1199.00),
(1022, 20, 1, 1899.00),
(1022, 13, 1, 349.00),
(1023, 9, 1, 2499.00),
(1023, 15, 1, 425.00),
(1024, 3, 1, 299.00),
(1025, 2, 2, 1999.00),
(1025, 6, 2, 249.00),
(1025, 13, 2, 349.00),
(1025, 1, 2, 699.00),
(1026, 5, 1, 499.00),
(1026, 7, 3, 1499.00),
(1026, 10, 3, 599.00),
(1026, 19, 3, 999.00),
(1027, 17, 3, 149.00),
(1027, 20, 1, 1899.00),
(1027, 6, 1, 249.00),
(1027, 2, 1, 1999.00),
(1028, 19, 3, 999.00),
(1028, 2, 1, 1999.00),
(1029, 7, 2, 1499.00),
(1029, 11, 2, 1799.00),
(1029, 8, 1, 899.00),
(1030, 1, 2, 699.00),
(1031, 5, 1, 499.00),
(1031, 12, 2, 1299.00),
(1031, 3, 2, 299.00),
(1032, 18, 2, 399.00),
(1033, 18, 1, 399.00),
(1034, 9, 2, 2499.00),
(1034, 17, 2, 149.00),
(1035, 1, 2, 699.00),
(1036, 18, 3, 399.00),
(1036, 1, 1, 699.00),
(1036, 4, 3, 1199.00),
(1036, 3, 1, 299.00),
(1037, 10, 2, 599.00),
(1038, 18, 1, 399.00),
(1038, 14, 1, 599.00),
(1038, 5, 1, 499.00),
(1039, 8, 2, 899.00),
(1039, 9, 1, 2499.00),
(1039, 6, 2, 249.00),
(1039, 4, 1, 1199.00),
(1040, 8, 3, 899.00),
(1040, 1, 1, 699.00),
(1041, 12, 3, 1299.00),
(1041, 17, 3, 149.00),
(1041, 13, 2, 349.00),
(1042, 2, 2, 1999.00),
(1042, 4, 3, 1199.00),
(1042, 14, 2, 599.00),
(1043, 14, 1, 599.00),
(1044, 3, 3, 299.00),
(1044, 11, 2, 1799.00),
(1044, 19, 3, 999.00),
(1044, 4, 2, 1199.00),
(1045, 7, 3, 1499.00),
(1045, 14, 2, 599.00),
(1046, 13, 2, 349.00),
(1046, 18, 2, 399.00),
(1046, 1, 1, 699.00),
(1047, 15, 3, 425.00),
(1047, 7, 1, 1499.00),
(1047, 17, 3, 149.00),
(1047, 16, 1, 199.00),
(1048, 8, 3, 899.00),
(1049, 8, 2, 899.00),
(1050, 13, 2, 349.00),
(1050, 16, 1, 199.00),
(1051, 2, 2, 1999.00),
(1051, 18, 1, 399.00),
(1051, 8, 2, 899.00),
(1051, 4, 3, 1199.00),
(1052, 20, 1, 1899.00),
(1052, 17, 3, 149.00),
(1052, 14, 2, 599.00),
(1052, 15, 2, 425.00),
(1053, 9, 1, 2499.00),
(1053, 15, 3, 425.00),
(1054, 5, 1, 499.00),
(1055, 14, 2, 599.00),
(1056, 13, 2, 349.00),
(1056, 19, 1, 999.00),
(1056, 1, 2, 699.00),
(1056, 20, 2, 1899.00),
(1057, 16, 2, 199.00),
(1057, 8, 2, 899.00),
(1058, 6, 2, 249.00),
(1058, 15, 3, 425.00),
(1058, 5, 3, 499.00),
(1058, 1, 3, 699.00),
(1059, 6, 2, 249.00),
(1059, 2, 1, 1999.00),
(1059, 9, 2, 2499.00),
(1059, 13, 2, 349.00),
(1060, 16, 1, 199.00),
(1061, 2, 1, 1999.00),
(1062, 5, 3, 499.00),
(1062, 16, 1, 199.00),
(1063, 20, 1, 1899.00),
(1063, 4, 2, 1199.00),
(1064, 13, 1, 349.00),
(1064, 7, 3, 1499.00),
(1064, 3, 2, 299.00),
(1064, 8, 3, 899.00),
(1065, 18, 1, 399.00),
(1065, 14, 3, 599.00),
(1065, 12, 3, 1299.00),
(1066, 14, 2, 599.00),
(1067, 20, 2, 1899.00),
(1067, 18, 2, 399.00),
(1067, 16, 3, 199.00),
(1068, 9, 2, 2499.00),
(1069, 16, 2, 199.00),
(1070, 9, 1, 2499.00),
(1070, 20, 3, 1899.00),
(1070, 18, 1, 399.00),
(1071, 16, 2, 199.00),
(1071, 20, 1, 1899.00),
(1072, 19, 3, 999.00),
(1072, 12, 3, 1299.00),
(1072, 16, 2, 199.00),
(1073, 9, 1, 2499.00),
(1073, 10, 3, 599.00),
(1073, 20, 1, 1899.00),
(1073, 8, 2, 899.00),
(1074, 9, 1, 2499.00),
(1074, 19, 1, 999.00),
(1074, 17, 2, 149.00),
(1074, 10, 1, 599.00),
(1075, 9, 1, 2499.00),
(1075, 2, 3, 1999.00),
(1076, 4, 2, 1199.00),
(1076, 1, 2, 699.00),
(1076, 10, 2, 599.00),
(1076, 16, 1, 199.00),
(1077, 19, 3, 999.00),
(1078, 3, 3, 299.00),
(1078, 8, 2, 899.00),
(1078, 4, 3, 1199.00),
(1079, 19, 3, 999.00),
(1079, 14, 3, 599.00),
(1079, 10, 1, 599.00),
(1080, 6, 1, 249.00);

-- One payment record per order
INSERT INTO payments (order_id, payment_date, payment_method, payment_status, amount_paid) VALUES
(1001, '2025-04-29', 'Wallet', 'Paid', 6093.00),
(1002, '2026-09-01', 'Credit Card', 'Paid', 299.00),
(1003, '2025-01-29', 'Debit Card', 'Paid', 8570.00),
(1004, '2025-12-14', 'UPI', 'Paid', 14591.00),
(1005, '2026-07-20', 'Debit Card', 'Paid', 5795.00),
(1006, '2025-08-31', 'Debit Card', 'Pending', 0.00),
(1007, '2025-06-30', 'Wallet', 'Paid', 1348.00),
(1008, '2025-08-16', 'Debit Card', 'Paid', 899.00),
(1009, '2025-03-10', 'Debit Card', 'Paid', 5244.00),
(1010, '2026-07-29', 'UPI', 'Paid', 5543.00),
(1011, '2026-10-05', 'Cash on Delivery', 'Paid', 8140.00),
(1012, '2025-05-03', 'UPI', 'Paid', 5995.00),
(1013, '2025-10-01', 'Wallet', 'Refunded', 2845.00),
(1014, '2025-07-26', 'Debit Card', 'Paid', 846.00),
(1015, '2025-04-25', 'Wallet', 'Refunded', 6595.00),
(1016, '2026-07-04', 'Cash on Delivery', 'Paid', 997.00),
(1017, '2025-08-09', 'Debit Card', 'Refunded', 2844.00),
(1018, '2025-05-08', 'Cash on Delivery', 'Paid', 1799.00),
(1019, '2026-08-26', 'UPI', 'Paid', 1999.00),
(1020, '2025-12-10', 'Credit Card', 'Paid', 3096.00),
(1021, '2026-08-13', 'UPI', 'Paid', 798.00),
(1022, '2025-12-30', 'Credit Card', 'Paid', 10643.00),
(1023, '2026-04-09', 'Net Banking', 'Paid', 2924.00),
(1024, '2025-02-24', 'Credit Card', 'Paid', 299.00),
(1025, '2026-05-13', 'Net Banking', 'Paid', 6592.00),
(1026, '2026-07-29', 'UPI', 'Paid', 9790.00),
(1027, '2025-02-28', 'Cash on Delivery', 'Paid', 4594.00),
(1028, '2025-09-03', 'Net Banking', 'Paid', 4996.00),
(1029, '2026-08-07', 'Wallet', 'Paid', 7495.00),
(1030, '2026-04-18', 'Cash on Delivery', 'Paid', 1398.00),
(1031, '2025-03-20', 'Credit Card', 'Paid', 3695.00),
(1032, '2026-07-11', 'Wallet', 'Paid', 798.00),
(1033, '2025-05-20', 'Debit Card', 'Paid', 399.00),
(1034, '2025-08-04', 'UPI', 'Paid', 5296.00),
(1035, '2026-03-11', 'Credit Card', 'Paid', 1398.00),
(1036, '2026-04-02', 'Debit Card', 'Paid', 5792.00),
(1037, '2025-06-03', 'UPI', 'Paid', 1198.00),
(1038, '2025-09-13', 'Net Banking', 'Paid', 1497.00),
(1039, '2025-12-10', 'Credit Card', 'Paid', 5994.00),
(1040, '2025-11-11', 'Net Banking', 'Paid', 3396.00),
(1041, '2025-03-15', 'UPI', 'Failed', 0.00),
(1042, '2026-08-21', 'Net Banking', 'Failed', 0.00),
(1043, '2026-08-18', 'Cash on Delivery', 'Paid', 599.00),
(1044, '2026-11-21', 'Wallet', 'Paid', 9890.00),
(1045, '2026-02-22', 'Wallet', 'Paid', 5695.00),
(1046, '2025-07-02', 'Net Banking', 'Paid', 2195.00),
(1047, '2026-11-06', 'Debit Card', 'Paid', 3420.00),
(1048, '2026-10-12', 'Debit Card', 'Paid', 2697.00),
(1049, '2025-07-23', 'Cash on Delivery', 'Paid', 1798.00),
(1050, '2026-03-01', 'Credit Card', 'Pending', 0.00),
(1051, '2026-03-16', 'Cash on Delivery', 'Paid', 9792.00),
(1052, '2025-11-26', 'Debit Card', 'Failed', 0.00),
(1053, '2026-06-19', 'Debit Card', 'Paid', 3774.00),
(1054, '2025-12-13', 'Credit Card', 'Paid', 499.00),
(1055, '2025-06-10', 'Debit Card', 'Paid', 1198.00),
(1056, '2026-03-05', 'Net Banking', 'Paid', 6893.00),
(1057, '2026-07-14', 'Net Banking', 'Paid', 2196.00),
(1058, '2025-12-11', 'UPI', 'Paid', 5367.00),
(1059, '2026-03-18', 'Debit Card', 'Paid', 8193.00),
(1060, '2026-03-12', 'Wallet', 'Paid', 199.00),
(1061, '2025-12-26', 'Credit Card', 'Paid', 1999.00),
(1062, '2025-01-22', 'Cash on Delivery', 'Paid', 1696.00),
(1063, '2025-09-24', 'UPI', 'Paid', 4297.00),
(1064, '2025-11-16', 'Cash on Delivery', 'Paid', 8141.00),
(1065, '2026-08-03', 'Debit Card', 'Paid', 6093.00),
(1066, '2026-03-12', 'Wallet', 'Paid', 1198.00),
(1067, '2026-03-24', 'Cash on Delivery', 'Paid', 5193.00),
(1068, '2025-09-13', 'Credit Card', 'Paid', 4998.00),
(1069, '2026-11-19', 'Credit Card', 'Paid', 398.00),
(1070, '2025-12-31', 'UPI', 'Paid', 8595.00),
(1071, '2026-02-23', 'UPI', 'Paid', 2297.00),
(1072, '2026-02-24', 'Net Banking', 'Paid', 7292.00),
(1073, '2025-12-10', 'UPI', 'Paid', 7993.00),
(1074, '2025-07-10', 'Debit Card', 'Paid', 4395.00),
(1075, '2025-01-20', 'Debit Card', 'Paid', 8496.00),
(1076, '2026-10-19', 'UPI', 'Paid', 5193.00),
(1077, '2025-03-08', 'Wallet', 'Paid', 2997.00),
(1078, '2025-06-06', 'Cash on Delivery', 'Pending', 0.00),
(1079, '2026-04-08', 'Cash on Delivery', 'Pending', 0.00),
(1080, '2025-08-09', 'Credit Card', 'Paid', 249.00);

-- Check the imported tables and row counts
SHOW TABLES;
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments;
select * from customers;

select count(*) as total_orders
from orders;
select sum(total_amount) as total_amount
from orders;
select avg(total_amount) as total_amount
from orders;
select min(total_amount) as min_amount
from orders;
select max(total_amount) as max_amount
from orders;
select order_status,count(*)
from orders
group by order_status;
select order_status,sum(total_amount)
from orders
group by order_status;

SELECT
    customer_id,
    order_status,
    COUNT(order_id) AS no_of_orders
FROM orders
where order_status= 'Cancelled' or order_status= 'Delivered'
GROUP BY customer_id, order_status;

select customer_id,count(order_id) as total_orders
from orders
group by customer_id
having total_orders > 3;
use retail_sales;
select customer_id,sum(total_amount) as total
from orders
group by customer_id
having total > 10000;
select customer_id,sum(total_amount) as total
from orders
where order_status='Delivered'
group by customer_id
having total > 5000;
select customer_id,sum(total_amount) as total
from orders
group by customer_id
order by total desc
limit 5;
select city,sum(total_amount) as total from customers inner join orders
on customers.customer_id=orders.customer_id
group by city
order by total desc;
select city,count(customer_id) as count from customers
group by city
order by count desc;
select city,count(order_id) as no_of_orders from customers inner join orders
on customers.customer_id=orders.customer_id
group by city
order by no_of_orders desc;
select city,sum(total_amount) as total_revenue from customers inner join orders
on customers.customer_id=orders.customer_id
group by city
order by total_revenue desc;
select * from customers;
select customer_name,customers.customer_id,order_id from customers left join orders
on customers.customer_id=orders.customer_id
where order_id is null;
select products.product_id,product_name,order_id from products left join order_items
on products.product_id=order_items.product_id
where order_id is null;
select distinct product_name,count(order_id) as count from products left join order_items
on products.product_id=order_items.product_id
where order_id is not null
group by product_name;
use retail_sales;

SELECT
    c.customer_id,
    c.customer_name,
    SUM(p.amount_paid) AS total_amount_paid,
    COUNT(p.payment_id) AS successful_payments
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_amount_paid DESC;
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_sales,
    AVG(total_amount) AS average_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    year ASC,
    month ASC;
select * from order_items;
select products.product_id,product_name,category,sum(quantity) as sales_quamtity,sum(unit_price) as revenue
from products inner join order_items
on products.product_id=order_items.product_id
group by product_name,product_id,category
order by revenue desc
limit 10; 
select * from order_items;
select category,sum(price) as highest_revenue from products
group by category
order by highest_revenue desc
limit 1;
SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS total_products,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    AVG(oi.unit_price) AS average_selling_price
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.total_amount) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(total_amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS customer_spending
)
ORDER BY total_spending DESC; 
use retail_sales;
SELECT
    customers.customer_name,
    orders.order_id,
    products.product_name,
    order_items.quantity,
    payments.payment_method,
    payments.payment_status
FROM customers
INNER JOIN orders
    ON customers.customer_id = orders.customer_id
INNER JOIN order_items
    ON orders.order_id = order_items.order_id
INNER JOIN products
    ON order_items.product_id = products.product_id
INNER JOIN payments
    ON orders.order_id = payments.order_id
ORDER BY orders.order_id ASC;
select customers.customer_id,customers.customer_name,count(distinct orders.order_id),sum(order_items.quantity)
from customers inner join orders on customers.customer_id=orders.customer_id
inner join order_items on orders.order_id=order_items.order_id
group by customer_id,customer_name
order by customer_id;
#32
select customers.customer_id,customer_name,orders.order_id,payment_method,amount_paid
from customers inner join orders on customers.customer_id=orders.customer_id
inner join payments on orders.order_id=payments.order_id
#33
select order_id,total_amount,
case 
when total_amount>5000 then 'High value'
when total_amount>=2000 then 'Medium value'
else 'Low value'
end as order_category
from orders;
select distinct order_status from orders;
#34
select order_id,
case 
when order_status='Delivered' then 'Completed'
when order_status='Shipped' then 'In transit'
when order_status='Cancelled' then 'Cancelled'
else 'Processing/Any other'
end as delivery_category
from orders;
#35
select customers.customer_id,customer_name,sum(orders.total_amount),
case when sum(total_amount)>15000 then 'Premium'
when sum(total_amount)>=8000 then 'Regular'
else 'Budget'
end as Category
from customers inner join orders
on customers.customer_id=orders.customer_id
group by customer_id,customer_name
order by sum(orders.total_amount) desc;
#36
use retail_sales;
SELECT
    COUNT(order_id) AS total_orders,
    COUNT(CASE WHEN order_status = 'Delivered' THEN 1 END) AS no_of_delivered_orders,
    COUNT(CASE WHEN order_status = 'Shipped' THEN 1 END) AS no_of_shipped_orders,
    COUNT(CASE WHEN order_status = 'Cancelled' THEN 1 END) AS no_of_cancelled_orders,
    COUNT(CASE WHEN order_status = 'Pending' THEN 1 END) AS no_of_pending_orders
FROM orders;
 #37
 select order_id,customer_id,total_amount
 from orders
 where total_amount>(
 select avg(total_amount)
 from orders)
 order by total_amount desc;
 #38
 select order_id,customer_id,total_amount 
 from orders
 where total_amount>(
 select max(total_amount)
 from orders
 where customer_id=5)
 order by total_amount desc;
 #39
 select customer_id,sum(total_amount) as total_spend
 from orders
 group by customer_id
 having sum(total_amount)>(
 select avg(total_spend)
 from (select customer_id,sum(total_amount) as total_spend
 from orders
 group by customer_id) as customer_totals
 )
 order by total_spend desc;
 #40
 select distinct customer_id,customer_name
 from customers
 where customer_id in (
 select customer_id
 from orders
 where total_amount>(
 select avg(total_amount)
 from orders
 ))
 order by customer_id;
 #41
 select order_id,customer_id,total_amount
 from orders
 where total_amount in (
 select max(total_amount)
 from orders)
 order by order_id;
 #42
 select customer_id,customer_name
 from customers
 where customer_id not in (
 select customer_id
 from orders);
 #43
 select customer_id,customer_name
 from customers
 where not exists (
 select customer_id
 from orders
 where orders.customer_id=customers.customer_id);
 #44
 select customer_id,customer_name
 from customers
 where exists (
 select customer_id
 from orders
 where orders.customer_id=customers.customer_id);
 #45
 with customer_spending as(
 select customer_id,sum(total_amount) as total_spend
 from orders
 group by customer_id)
 
 select customer_id
 from customer_spending
 where total_spend>20000;
 #46
 with customer_spending as(
 select customer_id,sum(total_amount) as total_spend
 from orders
 group by customer_id),
 average_spending as(
 select avg(total_spend) as avg_spend
 from customer_spending)
 select customer_id,total_spend
 from customer_spending
 where total_spend > (
 select avg_spend
 from average_spending);
 #47
 select order_id,customer_id,total_amount,
 row_number() over (
 order by total_amount desc)
 as rank_num
 from orders;
 #48
 select customer_id,total_amount,
 dense_rank() over (
 order by total_amount desc)
 as rank_num
 from orders;
 #49
 SELECT
    order_id,
    customer_id,
    total_amount,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY total_amount DESC
    ) AS rank_num
FROM orders;
#50
WITH ranked_orders AS (
    SELECT
        order_id,
        customer_id,
        total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY total_amount DESC
        ) AS rank_num
    FROM orders
)
SELECT order_id, customer_id, total_amount
FROM ranked_orders
WHERE rank_num = 1;