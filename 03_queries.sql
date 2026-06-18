-- ==============================================================================
-- Enterprise E-Commerce Database - Transactions & Analytics
-- ==============================================================================

USE ecommerce_core;

-- 1. محاكاة إنشاء طلب حقيقي (Transaction)
START TRANSACTION;
INSERT INTO orders (user_id, status, total_amount) VALUES (3, 'PENDING', 2000.00);
SET @new_order_id = LAST_INSERT_ID();
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (@new_order_id, 1, 1, 2000.00);
UPDATE products SET stock = stock - 1 WHERE id = 1 AND stock >= 1;
COMMIT;

-- 2. تقرير المبيعات الشهري الناجح
SELECT 
    DATE_FORMAT(created_at, '%Y-%m') AS sales_month,
    COUNT(id) AS total_orders,
    SUM(total_amount) AS monthly_revenue
FROM orders
WHERE status IN ('PAID', 'SHIPPED', 'DELIVERED')
GROUP BY sales_month
ORDER BY sales_month DESC;

-- 3. أفضل العملاء إنفاقاً (استخدام Window Functions المتقدمة)
WITH CustomerTotals AS (
    SELECT 
        u.id, 
        u.first_name, 
        u.last_name, 
        SUM(o.total_amount) AS total_spent
    FROM users u
    JOIN orders o ON u.id = o.user_id
    WHERE o.status != 'CANCELLED'
    GROUP BY u.id
)
SELECT 
    first_name, 
    last_name, 
    total_spent,
    RANK() OVER (ORDER BY total_spent DESC) as customer_rank
FROM CustomerTotals
LIMIT 5;

-- 4. تنبيهات المخزون الحرج
SELECT 
    p.sku,
    p.name AS product_name,
    c.name AS category_name,
    p.stock
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE p.stock < 15
ORDER BY p.stock ASC;