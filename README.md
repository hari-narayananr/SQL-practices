# SQL-practices

# 100 MySQL Practice Questions & Solutions
A collection of 100 MySQL practice questions and solved SQL queries using the Sakila database, covering beginner to advanced concepts, including filtering, aggregation, joins, subqueries, CTEs, window functions, and real-world business analysis.

## 📌 About the Project

This repository contains **100 SQL practice questions with their corresponding solved queries**, developed using the **Sakila Sample Database**.

The main objective of this project is to strengthen SQL skills through practical exercises, starting with fundamental SQL queries and gradually progressing to intermediate and advanced concepts.

Instead of focusing only on SQL syntax, these exercises provide opportunities to understand how to retrieve, filter, manipulate, aggregate, and analyse data from a relational database.

Each question includes a problem description, an SQL solution, and an expected output description to help verify the results.

## 🗄️ Database Used

**Sakila Sample Database (MySQL)**

Sakila is a sample database that represents a DVD rental business. It contains related tables covering films, actors, customers, rentals, payments, stores, and other business information.

Some of the tables used in this project include:

- `actor` – Actor information
- `film` – Film details
- `customer` – Customer information
- `rental` – Rental transactions
- `payment` – Payment records
- `inventory` – Film inventory
- `category` – Film categories
- `staff` – Staff information
- `store` – Store details

## 📚 Topics Covered

The 100 questions are organised into five progressive sections.

| Level | Questions | Concepts |
|---|---:|---|
| Beginner | 1–25 | SELECT, DISTINCT, WHERE, ORDER BY, LIMIT, LIKE, IN, BETWEEN, NULL handling |
| Beginner–Intermediate | 26–40 | COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING |
| Intermediate | 41–60 | INNER JOIN, LEFT JOIN, multiple-table joins, date functions |
| Intermediate–Advanced | 61–80 | Subqueries, EXISTS, CASE, CTEs, RANK, ROW_NUMBER, LAG, window functions |
| Advanced | 81–100 | Business analysis, revenue analysis, UNION, views, indexes, EXPLAIN |

## 🎯 Key Learning Objectives

Through these exercises, I practised:

- Writing SQL queries to retrieve specific information.
- Applying filtering and sorting conditions.
- Performing aggregations and grouping data.
- Understanding relationships between multiple tables.
- Combining data using different types of joins.
- Writing subqueries and Common Table Expressions (CTEs).
- Applying conditional logic using CASE statements.
- Using window functions for ranking and analytical calculations.
- Solving business-oriented questions involving rentals, payments, revenue, and customer behaviour.
- Understanding database views, indexes, and query execution plans.

## 📂 Repository Contents

- **100 SQL Practice Questions:** Problem descriptions arranged from beginner to advanced.
- **SQL Solutions:** Corresponding queries for all 100 questions.
- **Expected Outputs:** Output descriptions to help validate query results.
- **Sakila Database Files:** Database schema and sample data used for practice.

## ⚙️ Requirements

- MySQL Server
- MySQL Workbench (recommended)
- Sakila Sample Database
- MySQL 8.0+ recommended for CTEs and window functions.

## 🚀 How to Use

1. Set up the Sakila database in MySQL.
2. Select the database:

   ```sql
   USE sakila;
   ```

3. Read a question and try writing the query independently.
4. Execute your query in MySQL Workbench.
5. Compare your result with the provided solution and expected output.
6. Understand the logic behind the query before moving to the next question.

## 📈 Learning Approach

The questions are arranged progressively to build a strong foundation in SQL and develop the ability to solve increasingly complex data problems.

The focus is on **hands-on practice, query writing, problem-solving, and understanding relational data** rather than simply memorising SQL commands.

## 🛠️ Technologies Used

- MySQL
- MySQL Workbench
- Sakila Sample Database

---

**Project Goal:** Build strong SQL fundamentals and develop practical database querying and data analysis skills through 100 hands-on exercises.
