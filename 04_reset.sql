-- ==============================================================================
-- Enterprise E-Commerce Database - Safe Reset Script
-- ==============================================================================

USE ecommerce_core;

-- إيقاف قيود العلاقات مؤقتاً لتجنب انهيار الـ Foreign Keys
SET FOREIGN_KEY_CHECKS = 0;

-- تفريغ الجداول من الأسفل للأعلى (من الجداول التابعة إلى الأساسية)
TRUNCATE TABLE order_items;
TRUNCATE TABLE orders;
TRUNCATE TABLE products;
TRUNCATE TABLE categories;
TRUNCATE TABLE users;

-- إعادة تفعيل قيود العلاقات فوراً
SET FOREIGN_KEY_CHECKS = 1;