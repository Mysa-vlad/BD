-- =========================
-- ЛАБОРАТОРНА РОБОТА №2
-- Інтернет-магазин
-- =========================

-- 🔹 Таблиця користувачів
CREATE TABLE users (
user_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
password VARCHAR(100) NOT NULL,
phone VARCHAR(20)
);

-- 🔹 Таблиця категорій
CREATE TABLE categories (
category_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL UNIQUE
);

-- 🔹 Таблиця товарів
CREATE TABLE products (
product_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
price NUMERIC(10,2) NOT NULL CHECK (price > 0),
stock INTEGER NOT NULL CHECK (stock >= 0),
category_id INTEGER,
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- 🔹 Таблиця замовлень
CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
user_id INTEGER NOT NULL,
order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
status VARCHAR(50) DEFAULT 'new',
FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 🔹 Таблиця позицій замовлення (M:N)
CREATE TABLE order_items (
order_item_id SERIAL PRIMARY KEY,
order_id INTEGER NOT NULL,
product_id INTEGER NOT NULL,
quantity INTEGER NOT NULL CHECK (quantity > 0),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 🔹 Таблиця оплат
CREATE TABLE payments (
payment_id SERIAL PRIMARY KEY,
order_id INTEGER UNIQUE,
amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
method VARCHAR(50),
FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- =========================
-- 🔽 INSERT ДАНІ
-- =========================

-- Users
INSERT INTO users (name, email, password, phone) VALUES
('Ivan Ivanov', '[ivan@gmail.com](mailto:ivan@gmail.com)', '1234', '0991111111'),
('Petro Petrov', '[petro@gmail.com](mailto:petro@gmail.com)', '1234', '0992222222'),
('Anna Shevchenko', '[anna@gmail.com](mailto:anna@gmail.com)', '1234', '0993333333');

-- Categories
INSERT INTO categories (name) VALUES
('Electronics'),
('Clothing'),
('Books');

-- Products
INSERT INTO products (name, price, stock, category_id) VALUES
('Laptop', 25000.00, 10, 1),
('T-shirt', 500.00, 50, 2),
('Book SQL', 300.00, 20, 3);

-- Orders
INSERT INTO orders (user_id, status) VALUES
(1, 'completed'),
(2, 'pending'),
(3, 'new');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 3);

-- Payments
INSERT INTO payments (order_id, amount, method) VALUES
(1, 25600.00, 'card'),
(2, 1500.00, 'cash'),
(3, 300.00, 'card');
