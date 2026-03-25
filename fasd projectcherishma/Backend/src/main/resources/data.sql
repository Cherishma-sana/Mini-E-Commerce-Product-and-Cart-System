-- Seed professional product catalog if missing
INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Sony WH-1000XM5 Headphones', 'Industry-leading wireless noise-cancelling headphones with crystal clear calls.', 24999.0, 'Electronics', 35, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Sony WH-1000XM5 Headphones');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Apple iPad Air 11', 'Powerful and lightweight tablet with stunning display for work and entertainment.', 59999.0, 'Electronics', 18, 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Apple iPad Air 11');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Logitech MX Master 3S', 'Ergonomic precision mouse designed for creators and professionals.', 9999.0, 'Electronics', 62, 'https://images.unsplash.com/photo-1527814050087-3793815479db?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Logitech MX Master 3S');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Nike Pegasus Running Shoes', 'Responsive running shoes built for daily training and race-day confidence.', 8499.0, 'Sports', 42, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Nike Pegasus Running Shoes');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Adidas Training Duffel', 'Spacious gym bag with ventilated shoe compartment and water-resistant base.', 3299.0, 'Sports', 55, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Adidas Training Duffel');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Decathlon Yoga Mat Pro', 'High-grip yoga mat with extra cushioning for daily workouts.', 1599.0, 'Sports', 70, 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Decathlon Yoga Mat Pro');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Levi''s Slim Fit Denim Jacket', 'Classic denim jacket with modern fit for everyday style.', 4299.0, 'Fashion', 28, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Levi''s Slim Fit Denim Jacket');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Fossil Stainless Steel Watch', 'Timeless analog watch with premium build and water resistance.', 11499.0, 'Fashion', 22, 'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Fossil Stainless Steel Watch');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Ray-Ban Polarized Sunglasses', 'Iconic style sunglasses with polarized lenses for glare-free vision.', 8999.0, 'Fashion', 30, 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Ray-Ban Polarized Sunglasses');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Philips Air Fryer XL', 'Healthy cooking with rapid hot air technology and large family capacity.', 12999.0, 'Home', 26, 'https://images.unsplash.com/photo-1585515656973-5d71f7015f40?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Philips Air Fryer XL');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Dyson V8 Vacuum Cleaner', 'Cordless vacuum with strong suction and advanced filtration.', 28999.0, 'Home', 14, 'https://images.unsplash.com/photo-1558317374-067fb5f30001?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Dyson V8 Vacuum Cleaner');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'IKEA Study Lamp', 'Minimal desk lamp with adjustable arm and warm white lighting.', 1899.0, 'Home', 90, 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'IKEA Study Lamp');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Samsonite Laptop Backpack', 'Professional backpack with anti-theft pocket and USB charging port.', 4499.0, 'Accessories', 44, 'https://images.unsplash.com/photo-1509762774605-f07235a08f1f?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Samsonite Laptop Backpack');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Belkin USB-C Hub 7-in-1', 'Compact multi-port adapter for modern laptops and tablets.', 3499.0, 'Accessories', 58, 'https://images.unsplash.com/photo-1625842268584-8f3296236761?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Belkin USB-C Hub 7-in-1');

INSERT INTO products (name, description, price, category, stock, image_url, created_at, updated_at)
SELECT 'Anker 20W Fast Charger', 'Compact charger with high-speed power delivery for daily travel.', 1799.0, 'Accessories', 110, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?auto=format&fit=crop&w=900&q=80', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Anker 20W Fast Charger');

INSERT INTO cart (total_amount, created_at, updated_at)
SELECT 0.0, UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000
WHERE NOT EXISTS (SELECT 1 FROM cart WHERE id = 1);

-- Backfill missing/placeholder images by category
UPDATE products
SET image_url = CASE category
	WHEN 'Electronics' THEN 'https://images.unsplash.com/photo-1498049794561-7780e7231661?auto=format&fit=crop&w=900&q=80'
	WHEN 'Sports' THEN 'https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=900&q=80'
	WHEN 'Fashion' THEN 'https://images.unsplash.com/photo-1445205170230-053b83016050?auto=format&fit=crop&w=900&q=80'
	WHEN 'Home' THEN 'https://images.unsplash.com/photo-1484101403633-562f891dc89a?auto=format&fit=crop&w=900&q=80'
	WHEN 'Accessories' THEN 'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=900&q=80'
	ELSE image_url
END,
updated_at = UNIX_TIMESTAMP() * 1000
WHERE image_url IS NULL
   OR TRIM(image_url) = ''
   OR image_url LIKE '%via.placeholder.com%';
