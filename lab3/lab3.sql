-- =========================
-- ЛАБОРАТОРНА РОБОТА №3 (OLTP)
-- =========================

-- 🔹 SELECT (вибірка даних)

-- 1. Всі користувачі
SELECT * FROM users;

-- 2. Ім'я та email користувачів
SELECT name, email FROM users;

-- 3. Товари дорожчі за 1000
SELECT name, price FROM products
WHERE price > 1000;

-- 4. Замовлення конкретного користувача (user_id = 1)
SELECT * FROM orders
WHERE user_id = 1;

-- 5. Об'єднання (JOIN): замовлення + користувач
SELECT o.order_id, u.name, o.status
FROM orders o
JOIN users u ON o.user_id = u.user_id;

-- =========================
-- 🔹 INSERT (додавання даних)

-- Новий користувач
INSERT INTO users (name, email, password, phone)
VALUES ('Test User', '[test@gmail.com](mailto:test@gmail.com)', '1234', '0999999999');

-- Новий товар
INSERT INTO products (name, price, stock, category_id)
VALUES ('Phone', 15000, 5, 1);

-- =========================
-- 🔹 UPDATE (оновлення)

-- Змінити email користувача
UPDATE users
SET email = '[ivan_new@gmail.com](mailto:ivan_new@gmail.com)'
WHERE user_id = 1;

-- Змінити статус замовлення
UPDATE orders
SET status = 'completed'
WHERE order_id = 2;

-- =========================
-- 🔹 DELETE (видалення)

-- Видалити тестового користувача
DELETE FROM users
WHERE email = '[test@gmail.com](mailto:test@gmail.com)';

-- Видалити товар з id = 2
DELETE FROM products
WHERE product_id = 2;
