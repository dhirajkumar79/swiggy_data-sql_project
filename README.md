# 🍔 Swiggy Data Analysis using SQL

## 📌 Project Overview
This project analyzes Swiggy food order data using **PostgreSQL**. It covers data cleaning and answers 25 business questions about restaurants, cities, dishes, prices and ratings.

## 🛠️ Tools Used
- PostgreSQL
- SQL
- GitHub

## 🗂️ Dataset Columns
| Column | Data Type | Description |
|---|---|---|
| State | VARCHAR | State name |
| City | VARCHAR | City name |
| Order_Date | DATE | Date of order |
| Restaurant_Name | TEXT | Restaurant name |
| Location | VARCHAR | Restaurant area |
| Category | VARCHAR | Food category |
| Dish_Name | TEXT | Dish name |
| Price_INR | NUMERIC | Price in ₹ |
| Rating | NUMERIC | Dish rating |
| Rating_Count | INT | Number of ratings |

## 🧹 Data Cleaning
- Created a backup table to keep the raw data safe
- Checked for null values
- Trimmed extra spaces and standardized text case
- Removed duplicate records using `ROW_NUMBER()`

## 📋 Business Requirements
![BRD Part 1](BRD.png)
![BRD Part 2](BRD_2.png)

## 💻 SQL Queries
![SQL Query 1](sql_query_1.png)
![SQL Query 4](sql_query_4.png)
![SQL Query 7](sql_query_7.png)

## 📊 Output
![Output 1](opt_1.png)

## 💡 SQL Concepts Used
- Aggregate functions: `COUNT`, `SUM`, `AVG`
- `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`
- String functions: `TRIM`, `INITCAP`
- Date formatting: `TO_CHAR`
- CTE and window function: `ROW_NUMBER()`

## ▶️ How to Run
1. Create a database in PostgreSQL.
2. Run the `CREATE TABLE swiggy` statement.
3. Import the Swiggy CSV data into the table.
4. Run the remaining queries in order.

## 📄 Full SQL Code
👉 [View all queries](swiggy_project.sql)
