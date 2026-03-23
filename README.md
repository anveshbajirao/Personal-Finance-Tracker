 Personal Finance Tracker (MySQL Project)

 Project Overview

The **Personal Finance Tracker** is a MySQL-based database project designed to help users manage their **income, expenses, and budgets** efficiently. It allows tracking of financial transactions, analyzing spending patterns, and generating reports.

---

 Objective

* Track user income and expenses
* Categorize spending
* Generate monthly financial reports
* Calculate balance automatically

---

 Tools & Technologies

* **Database:** MySQL
* **Language:** SQL
* **Concepts Used:**

  * Joins
  * Group By
  * Aggregate Functions
  * Views
  * Foreign Keys

---

 Database Schema

### 1. Users

Stores user details

* user_id (Primary Key)
* name
* email

### 2. Categories

Stores expense categories

* category_id (Primary Key)
* category_name

### 3. Income

Tracks income sources

* income_id (Primary Key)
* user_id (Foreign Key)
* amount
* source
* income_date

### 4. Expenses

Tracks all expenses

* expense_id (Primary Key)
* user_id (Foreign Key)
* category_id (Foreign Key)
* amount
* expense_date
* description

---

 Features

✔ Add and manage users
✔ Track income and expenses
✔ Categorize expenses
✔ Monthly expense summary
✔ Category-wise spending analysis
✔ Balance calculation using views
✔ Export reports

---

 Sample Queries

### Monthly Expense Summary

```sql
SELECT user_id, MONTH(expense_date), SUM(amount)
FROM Expenses
GROUP BY user_id, MONTH(expense_date);
```

### Category-wise Spending

```sql
SELECT c.category_name, SUM(e.amount)
FROM Expenses e
JOIN Categories c ON e.category_id = c.category_id
GROUP BY c.category_name;
```

### Balance Calculation

```sql
SELECT 
    u.name,
    SUM(i.amount) - SUM(e.amount) AS balance
FROM Users u
LEFT JOIN Income i ON u.user_id = i.user_id
LEFT JOIN Expenses e ON u.user_id = e.user_id
GROUP BY u.user_id;
```

---

 Project Workflow

1. Create database and tables
2. Insert dummy data
3. Apply constraints (Primary Key, Foreign Key)
4. Write queries for analysis
5. Create views for reports
6. Export data for reporting

---

 How to Run

1. Open MySQL Workbench / phpMyAdmin
2. Create database:

```sql
CREATE DATABASE finance_tracker;
USE finance_tracker;
```

3. Run all table creation queries
4. Insert sample data
5. Execute queries for reports

---

 Future Enhancements

* Add budget limits
* Create dashboard (charts)
* Build frontend (HTML/CSS/JS)
* Add user authentication
* Mobile app integration

---

 Conclusion

This project demonstrates how SQL can be used to build a **real-world financial management system**. It covers important database concepts like relationships, aggregation, and reporting, making it useful for both academic and practical learning.

---



