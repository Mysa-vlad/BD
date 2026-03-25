# Лабораторна робота №2

## 📌 Опис

Перетворення ER-діаграми у реляційну схему PostgreSQL.

## 🧱 Таблиці:

* users
* categories
* products
* orders
* order_items
* payments

## 🔑 Ключі:

* PRIMARY KEY у кожній таблиці
* FOREIGN KEY:

  * orders.user_id → users.user_id
  * products.category_id → categories.category_id
  * order_items.order_id → orders.order_id
  * order_items.product_id → products.product_id
  * payments.order_id → orders.order_id

## ⚙️ Обмеження:

* CHECK (price > 0)
* CHECK (stock >= 0)
* CHECK (quantity > 0)
* UNIQUE (email, category name)
* NOT NULL для обов’язкових полів

## 📊 Дані

У кожній таблиці додано 3+ записів для тестування.

## 📎 Висновок

Було створено повноцінну реляційну схему бази даних та перевірено її працездатність через INSERT-запити.
