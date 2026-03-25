-- MySQL Database Schema for E-Commerce Application

-- Create database
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- Create Products table
CREATE TABLE IF NOT EXISTS products (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(500),
    price DOUBLE NOT NULL,
    category VARCHAR(255) NOT NULL,
    stock INT NOT NULL,
    image_url VARCHAR(500),
    created_at BIGINT NOT NULL,
    updated_at BIGINT NOT NULL,
    INDEX idx_category (category),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Cart table
CREATE TABLE IF NOT EXISTS cart (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    total_amount DOUBLE NOT NULL,
    created_at BIGINT NOT NULL,
    updated_at BIGINT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create CartItems table
CREATE TABLE IF NOT EXISTS cart_items (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cart_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    total_price DOUBLE NOT NULL,
    product_name VARCHAR(255),
    product_price DOUBLE,
    created_at BIGINT NOT NULL,
    FOREIGN KEY (cart_id) REFERENCES cart(id) ON DELETE CASCADE,
    INDEX idx_cart_id (cart_id),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample products
INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at) VALUES
('Wireless Headphones', 'Premium sound quality with noise cancellation', 79.99, 'Electronics', 50, 'https://via.placeholder.com/300?text=Headphones', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Running Shoes', 'Comfortable and durable running shoes for all terrains', 89.99, 'Sports', 35, 'https://via.placeholder.com/300?text=Shoes', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Winter Jacket', 'Stylish and warm jacket for winter season', 149.99, 'Fashion', 25, 'https://via.placeholder.com/300?text=Jacket', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Laptop Backpack', 'Durable backpack with multiple compartments for laptops', 59.99, 'Accessories', 40, 'https://via.placeholder.com/300?text=Backpack', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Gaming Mouse', 'High precision gaming mouse with RGB lighting', 45.99, 'Electronics', 60, 'https://via.placeholder.com/300?text=Mouse', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Smart Watch', 'Feature-rich smartwatch with health monitoring', 199.99, 'Electronics', 20, 'https://via.placeholder.com/300?text=SmartWatch', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Yoga Mat', 'Non-slip yoga mat for home workouts', 29.99, 'Sports', 45, 'https://via.placeholder.com/300?text=YogaMat', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Coffee Maker', 'Programmable coffee maker for seamless mornings', 69.99, 'Home', 30, 'https://via.placeholder.com/300?text=CoffeeMaker', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('USB-C Cable', 'Fast charging USB-C cable with durability', 12.99, 'Accessories', 100, 'https://via.placeholder.com/300?text=Cable', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Screen Protector', 'Tempered glass screen protector for smartphones', 9.99, 'Accessories', 80, 'https://via.placeholder.com/300?text=Protector', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000);

-- Create default cart
INSERT INTO cart (total_amount, created_at, updated_at) VALUES (0.0, UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000);
