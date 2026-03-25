USE ecommerce_db;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS cart (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    total_amount DOUBLE NOT NULL,
    created_at BIGINT NOT NULL,
    updated_at BIGINT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at) VALUES
('Screen Protector', 'Tempered glass screen protector for smartphones', 799, 'Accessories', 80, 'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('USB-C Cable', 'Fast charging USB-C cable with durability', 999, 'Accessories', 100, 'https://images.unsplash.com/photo-1625948515291-69613efd103f?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Yoga Mat', 'Non-slip yoga mat for home workouts', 2499, 'Sports', 45, 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Gaming Mouse', 'High precision gaming mouse with RGB lighting', 3999, 'Electronics', 60, 'https://images.unsplash.com/photo-1527814050087-3793815479db?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Laptop Backpack', 'Durable backpack with multiple compartments for laptops', 4999, 'Accessories', 40, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Coffee Maker', 'Programmable coffee maker for seamless mornings', 5999, 'Home', 30, 'https://images.unsplash.com/photo-1517668808822-9ebb02ae2a0e?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Wireless Headphones', 'Premium sound quality with noise cancellation', 6999, 'Electronics', 50, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Running Shoes', 'Comfortable and durable running shoes for all terrains', 7999, 'Sports', 35, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Winter Jacket', 'Stylish and warm jacket for winter season', 12999, 'Fashion', 25, 'https://images.unsplash.com/photo-1539533057592-4d14fc9d4a91?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000),
('Smart Watch', 'Feature-rich smartwatch with health monitoring', 16999, 'Electronics', 20, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&h=500&fit=crop', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000);

INSERT INTO cart (total_amount, created_at, updated_at) VALUES (0.0, UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000);
