-- =========================
-- ЛАБОРАТОРНА РОБОТА №5
-- НОРМАЛІЗОВАНА СХЕМА (3NF)
-- =========================

DROP TABLE IF EXISTS payments, order_items, orders, products, categories, users, order_status, payment_methods CASCADE;

-- 🔹 users
CREATE TABLE users (
user_id SERIAL PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100) UNIQUE,
password VARCHAR(100),
phone VARCHAR(20)
);

-- 🔹 categories
CREATE TABLE categories (
category_id SERIAL PRIMARY KEY,
name VARCHAR(100)
);

-- 🔹 products
CREATE TABLE products (
product_id SERIAL PRIMARY KEY,
name VARCHAR(100),
price NUMERIC(10,2),
stock INTEGER,
category_id INTEGER REFERENCES categories(category_id)
);

-- 🔹 order_status (НОВА)
CREATE TABLE order_status (
status_id SERIAL PRIMARY KEY,
status_name VARCHAR(50)
);

-- 🔹 orders
CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
user_id INTEGER REFERENCES users(user_id),
order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
status_id INTEGER REFERENCES order_status(status_id)
);

-- 🔹 order_items
CREATE TABLE order_items (
order_item_id SERIAL PRIMARY KEY,
order_id INTEGER REFERENCES orders(order_id),
product_id INTEGER REFERENCES products(product_id),
quantity INTEGER
);

-- 🔹 payment_methods (НОВА)
CREATE TABLE payment_methods (
method_id SERIAL PRIMARY KEY,
method_name VARCHAR(50)
);

-- 🔹 payments
CREATE TABLE payments (
payment_id SERIAL PRIMARY KEY,
order_id INTEGER UNIQUE REFERENCES orders(order_id),
amount NUMERIC(10,2),
payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
method_id INTEGER REFERENCES payment_methods(method_id)
);

-- =========================
-- 🔽 ДАНІ
-- =========================

INSERT INTO order_status (status_name) VALUES
('new'),
('pending'),
('completed');

INSERT INTO payment_methods (method_name) VALUES
('card'),
('cash');
