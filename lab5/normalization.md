# Лабораторна робота №5 — Нормалізація БД

## 📌 1. Початкова схема

Таблиці:

* users
* products
* categories
* orders
* order_items
* payments

---

## 📌 2. Аналіз проблем

### 🔴 Потенційні проблеми:

1. У таблиці orders:

   * status може дублюватися
2. У таблиці payments:

   * method повторюється
3. У products:

   * category залежить від category_id (ОК, але можна винести довідник)

---

## 📌 3. Функціональні залежності

### users

user_id → name, email, password, phone

### products

product_id → name, price, stock, category_id

### categories

category_id → name

### orders

order_id → user_id, order_date, status

### order_items

order_item_id → order_id, product_id, quantity

### payments

payment_id → order_id, amount, payment_date, method

---

## 📌 4. Нормальні форми

### 🔹 1NF

✔ Всі значення атомарні
✔ Немає списків у колонках

→ всі таблиці вже в 1NF

---

### 🔹 2NF

✔ Всі таблиці мають прості PK
✔ Немає часткових залежностей

→ всі таблиці в 2NF

---

### 🔹 3NF (ПРОБЛЕМИ)

❌ orders.status → повторюється
❌ payments.method → повторюється

👉 транзитивні залежності

---

## 📌 5. Нормалізація до 3NF

### 🔹 Було (orders):

orders(order_id, user_id, order_date, status)

### 🔹 Стало:

orders(order_id, user_id, order_date, status_id)

order_status:
status_id (PK), status_name

---

### 🔹 Було (payments):

payments(payment_id, order_id, amount, payment_date, method)

### 🔹 Стало:

payments(payment_id, order_id, amount, payment_date, method_id)

payment_methods:
method_id (PK), method_name

---

## 📌 6. Пояснення

* винесли довідники (status, method)
* прибрали дублювання текстових значень
* зменшили аномалії оновлення

---

## 📌 7. Висновок

Схема приведена до 3NF:

* відсутні транзитивні залежності
* зменшено дублювання
* покращена цілісність даних
