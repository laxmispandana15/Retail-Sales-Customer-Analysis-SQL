# Retail-Sales-Customer-Analysis-SQL
# Retail Sales & Customer Analysis Using MySQL

## Project Overview

**Project Title:** Retail Sales & Customer Analysis  
**Level:** Beginner–Intermediate  
**Database:** retail_sales_db  
**Technology:** MySQL

This project demonstrates SQL skills used by data analysts to explore and analyze retail sales data. It focuses on customer purchasing behavior, product performance, revenue generation, and sales trends.

The project uses a relational database containing customer, product, order, and order-item information to answer business-related questions using SQL queries.

## Objectives

- Create and manage a relational database using MySQL.
- Design tables with primary and foreign key relationships.
- Insert and manage sample retail sales data.
- Analyze overall sales revenue.
- Identify top-selling products.
- Understand customer purchasing behavior.
- Analyze monthly and category-wise revenue.
- Generate business insights using SQL queries.

## Project Structure

### 1. Database Setup

Created a database named `retail_sales_db`.

The database consists of four tables:

**Customers:** Stores customer details such as customer ID, name, city, and email.

**Products:** Stores product details such as product ID, product name, category, and price.

**Orders:** Stores order IDs, customer IDs, and order dates.

**Order_Items:** Stores product quantities associated with individual orders.

### 2. Data Insertion

Inserted sample data into all four tables using SQL INSERT statements.

Dataset details:
- 10 Customers
- 8 Products
- 15 Orders
- 25 Order Items

### 3. Data Analysis & Business Questions

The following SQL queries were developed to answer business questions.

#### Query 1: Calculate Total Revenue

```sql
SELECT
SUM(p.price * oi.quantity) AS total_revenue
FROM Order_Items oi
JOIN Products p
ON oi.product_id = p.product_id;
```

#### Query 2: Identify Top 5 Best-Selling Products

```sql
SELECT
p.product_name,
SUM(oi.quantity) AS total_quantity_sold
FROM Order_Items oi
JOIN Products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;
```

#### Query 3: Analyze Customer-Wise Spending

```sql
SELECT
c.customer_name,
SUM(p.price * oi.quantity) AS total_spending
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;
```

#### Query 4: Analyze Monthly Revenue

```sql
SELECT
DATE_FORMAT(o.order_date, '%Y-%m') AS month,
SUM(p.price * oi.quantity) AS monthly_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;
```

#### Query 5: Calculate Category-Wise Revenue

```sql
SELECT
p.category,
SUM(p.price * oi.quantity) AS category_revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;
```

#### Query 6: Find Customers Without Orders

```sql
SELECT
c.customer_id,
c.customer_name
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

#### Query 7: Calculate Average Order Value

```sql
SELECT AVG(order_total) AS average_order_value
FROM (
SELECT
o.order_id,
SUM(p.price * oi.quantity) AS order_total
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY o.order_id
) AS order_summary;
```

#### Query 8: Identify High-Value Orders

```sql
SELECT
o.order_id,
SUM(p.price * oi.quantity) AS order_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY o.order_id
HAVING order_revenue > 10000;
```

#### Query 9: Rank Customers Based on Spending

```sql
SELECT
customer_name,
total_spending,
RANK() OVER (
ORDER BY total_spending DESC
) AS spending_rank
FROM (
SELECT
c.customer_name,
SUM(p.price * oi.quantity) AS total_spending
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
) AS customer_sales;
```

#### Query 10: Classify Product Sales Performance

```sql
SELECT
p.product_name,
SUM(oi.quantity) AS units_sold,
CASE
WHEN SUM(oi.quantity) >= 5 THEN 'High Sales'
WHEN SUM(oi.quantity) >= 3 THEN 'Medium Sales'
ELSE 'Low Sales'
END AS sales_performance
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;
```

## SQL Concepts Used

- SELECT, WHERE and ORDER BY
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate Functions (SUM, AVG, COUNT)
- Subqueries
- CASE Statements
- Window Functions (RANK)
- Date Functions

## Findings

The SQL analysis helps identify:

- Overall revenue generated through product sales.
- Top-selling products based on quantities sold.
- Customers contributing the highest sales revenue.
- Monthly revenue trends.
- Revenue contribution from different product categories.
- Customers who have not placed orders.
- High-value orders and product sales performance.

## Conclusion

This project demonstrates practical SQL skills through relational database creation, data management, and business-oriented analysis. It provides insights into customer spending patterns, product performance, and retail sales trends.

## How to Use

1. Install MySQL and MySQL Workbench.
2. Clone or download this repository.
3. Open `01_Create_Database.sql` and execute it.
4. Execute `02_Insert_Sample_Data.sql`.
5. Open `03_SQL_Analysis_Queries.sql`.
6. Execute the queries to explore retail sales data.


**Skills:** MySQL | SQL | Data Analysis | Database Management
