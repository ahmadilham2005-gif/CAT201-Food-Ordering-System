-- 1. Create the Database
CREATE DATABASE IF NOT EXISTS food_ordering_db;
USE food_ordering_db;

-- 2. Create Users Table (For Customers)
CREATE TABLE IF NOT EXISTS users (
                                     id INT AUTO_INCREMENT PRIMARY KEY,
                                     username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
    );

-- 3. Create Admin Table (For Dashboard Access)
CREATE TABLE IF NOT EXISTS admin (
                                     id INT AUTO_INCREMENT PRIMARY KEY,
                                     username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
    );

-- 4. Create Menu Table (The Food Items)
-- Note: We use 'image_url' to match your JSP logic
CREATE TABLE IF NOT EXISTS menu (
                                    id INT AUTO_INCREMENT PRIMARY KEY,
                                    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(255),
    category VARCHAR(50)
    );

-- 5. Create Cart Table (Temporary Storage)
CREATE TABLE IF NOT EXISTS cart (
                                    id INT AUTO_INCREMENT PRIMARY KEY,
                                    uid INT NOT NULL,
                                    fid INT NOT NULL,
                                    quantity INT DEFAULT 1,
                                    FOREIGN KEY (uid) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (fid) REFERENCES menu(id) ON DELETE CASCADE
    );

-- 6. Create Orders Table (For Admin View)
CREATE TABLE IF NOT EXISTS orders (
                                      id INT AUTO_INCREMENT PRIMARY KEY,
                                      order_id VARCHAR(50) NOT NULL, -- To group multiple items under one Order ID
    customer_name VARCHAR(100) NOT NULL,
    food_name VARCHAR(100) NOT NULL, -- Storing name directly for simplicity
    quantity INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending', -- Pending, Completed, Cancelled
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );

-- ==========================================
-- DUMMY DATA (To help you test immediately)
-- ==========================================

-- Default Admin (Login: admin / admin123)
INSERT INTO admin (username, password) VALUES ('admin', 'admin123');

-- Default Food Items
INSERT INTO menu (name, description, price, image_url, category) VALUES
                                                                     ('Cheeseburger', 'Juicy beef patty with cheddar cheese', 12.99, 'burger.jpg', 'Burger'),
                                                                     ('Pepperoni Pizza', 'Classic pizza with spicy pepperoni', 15.50, 'pizza.jpg', 'Pizza'),
                                                                     ('Iced Latte', 'Cold brewed coffee with fresh milk', 7.00, 'latte.jpg', 'Drinks');

-- Default User (Login: test@test.com / 123456)
INSERT INTO users (username, email, password) VALUES ('John Doe', 'test@test.com', '123456');