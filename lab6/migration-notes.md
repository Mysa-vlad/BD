# Лабораторна робота №6 — Prisma міграції

## 📌 1. Початковий стан

Було виконано `npx prisma db pull` для імпорту схеми з PostgreSQL.

---

## 📌 2. Міграція 1 — Додавання таблиці Review

Було додано модель Review:

* rating
* comment
* зв’язок з Product

Команда:
npx prisma migrate dev --name add-review-table

---

## 📌 3. Міграція 2 — Додавання поля isAvailable

У таблицю Product додано поле:

isAvailable BOOLEAN DEFAULT true

Команда:
npx prisma migrate dev --name add-product-field

---

## 📌 4. Міграція 3 — Нормалізація (status, method)

Було додано:

* OrderStatus
* PaymentMethod

Команда:
npx prisma migrate dev --name normalize-schema

---

## 📌 5. Перевірка

Використано Prisma Client для:

* вставки даних
* отримання продуктів з відгуками

---

## 📎 Висновок

Було виконано міграції схеми бази даних за допомогою Prisma ORM. Зміни застосовуються поступово та зберігаються в історії міграцій.
