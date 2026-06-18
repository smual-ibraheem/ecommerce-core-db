-- ==============================================================================
-- Enterprise E-Commerce Database - Seed Data
-- ==============================================================================

USE ecommerce_core;

-- إدخال الفئات
INSERT INTO categories (name, slug) VALUES 
('Laptops', 'laptops'),
('Accessories', 'accessories'),
('Monitors', 'monitors');

-- إدخال المستخدمين (مع كلمات مرور مشفرة وهمية)
INSERT INTO users (first_name, last_name, email, password_hash) VALUES 
('Ahmad', 'Ali', 'ahmad@example.com', '$2y$10$abcdefghijklmnopqrstuv'),
('Sara', 'Khaled', 'sara@example.com', '$2y$10$abcdefghijklmnopqrstuv'),
('Omar', 'Hassan', 'omar@example.com', '$2y$10$abcdefghijklmnopqrstuv');

-- إدخال المنتجات (برموز SKU واقعية للمخازن)
INSERT INTO products (category_id, sku, name, price, stock) VALUES 
(1, 'LAP-MAC-M2', 'MacBook Pro M2', 2000.00, 10),
(2, 'ACC-LOG-MX3', 'Logitech MX Master 3', 100.00, 50),
(3, 'MON-DELL-27', 'Dell UltraSharp 27', 450.00, 5);

-- إدخال الطلبات
INSERT INTO orders (user_id, status, total_amount) VALUES 
(1, 'DELIVERED', 2100.00),
(2, 'PENDING', 450.00);

-- إدخال تفاصيل الطلبات (تسجيل السعر وقت الشراء)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES 
(1, 1, 1, 2000.00), 
(1, 2, 1, 100.00),  
(2, 3, 1, 450.00);