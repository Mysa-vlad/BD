-- =========================
-- ЛАБОРАТОРНА РОБОТА №4 (OLAP)
-- =========================

-- 🔹 1. АГРЕГАЦІЯ

-- 1. Кількість користувачів
SELECT COUNT(*) AS total_users
FROM users;

-- 2. Середня ціна товарів
SELECT AVG(price) AS avg_price
FROM products;

-- 3. Максимальна ціна товару
SELECT MAX(price) AS max_price
FROM products;

-- 4. Загальна сума оплат
SELECT SUM(amount) AS total_revenue
FROM payments;

-- =========================
-- 🔹 2. GROUP BY

-- 5. Кількість товарів у кожній категорії
SELECT c.name, COUNT(p.product_id) AS product_count
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.name;

-- =========================
-- 🔹 3. HAVING

-- 6. Категорії з більше ніж 1 товаром
SELECT c.name, COUNT(p.product_id) AS product_count
FROM categories c
JOIN products p ON c.category_id = p.category_id
GROUP BY c.name
HAVING COUNT(p.product_id) > 1;

-- =========================
-- 🔹 4. JOIN

-- 7. INNER JOIN (замовлення + користувачі)
SELECT o.order_id, u.name, o.status
FROM orders o
INNER JOIN users u ON o.user_id = u.user_id;

-- 8. LEFT JOIN (всі користувачі навіть без замовлень)
SELECT u.name, o.order_id
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;

-- 9. JOIN + агрегація (сума замовлень по користувачах)
SELECT u.name, SUM(p.amount) AS total_spent
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY u.name;

-- =========================
-- 🔹 5. ПІДЗАПИТИ

-- 10. Користувачі, які зробили більше ніж середня сума витрат
SELECT name
FROM users
WHERE user_id IN (
SELECT o.user_id
FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY o.user_id
HAVING SUM(p.amount) > (
SELECT AVG(amount) FROM payments
)
);

-- 11. Товари дорожчі за середню ціну
SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- 12. Кількість замовлень кожного користувача (підзапит у SELECT)
SELECT u.name,
(SELECT COUNT(*) FROM orders o WHERE o.user_id = u.user_id) AS order_count
FROM users u;
