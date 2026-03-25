USE ecommerce_db;

UPDATE products SET image_url='https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&h=500&fit=crop' WHERE name='Wireless Headphones';

UPDATE products SET image_url='https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&h=500&fit=crop' WHERE name='Running Shoes';

UPDATE products SET image_url='https://images.unsplash.com/photo-1539533057592-4d14fc9d4a91?w=500&h=500&fit=crop' WHERE name='Winter Jacket';

UPDATE products SET image_url='https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=500&fit=crop' WHERE name='Laptop Backpack';

UPDATE products SET image_url='https://images.unsplash.com/photo-1527814050087-3793815479db?w=500&h=500&fit=crop' WHERE name='Gaming Mouse';

UPDATE products SET image_url='https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&h=500&fit=crop' WHERE name='Smart Watch';

UPDATE products SET image_url='https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=500&h=500&fit=crop' WHERE name='Yoga Mat';

UPDATE products SET image_url='https://images.unsplash.com/photo-1517668808822-9ebb02ae2a0e?w=500&h=500&fit=crop' WHERE name='Coffee Maker';

UPDATE products SET image_url='https://images.unsplash.com/photo-1625948515291-69613efd103f?w=500&h=500&fit=crop' WHERE name='USB-C Cable';

UPDATE products SET image_url='https://images.unsplash.com/photo-1580910051074-3eb694886505?w=500&h=500&fit=crop' WHERE name='Screen Protector';

SELECT name, price, image_url FROM products;
