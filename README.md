# 🗄️ DataDigger
### E-Commerce Database Management System

**A MySQL project for managing customers, products, orders, and order details.**

---

## 📌 About the Project

**DataDigger** is a MySQL-based database project that simulates the database system of a small e-commerce store. It organizes customer details, product information, customer orders, and the individual products included in each order.

The project demonstrates practical SQL skills through relational database design, CRUD operations, table relationships, data filtering, joins, and sales analysis.

## ✨ Key Features

- 🗂️ Database design with four related tables
- 🔑 Primary Key and Foreign Key relationships
- 🔗 Referential integrity using `ON DELETE CASCADE`
- ➕ Insert, retrieve, update, and delete records (CRUD)
- 🔍 Data filtering using `WHERE`, `BETWEEN`, `CURDATE()`, and `INTERVAL`
- ↕️ Sorting and limiting records with `ORDER BY` and `LIMIT`
- 📊 Aggregate functions: `SUM()`, `COUNT()`, `AVG()`, `MAX()`, and `MIN()`
- 🤝 Table relationships using `JOIN`
- 📈 Sales analysis, total revenue, and best-selling product reports

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Relational database management |
| SQL | Creating, managing, and analysing data |
| MySQL Workbench | SQL query editor and database interface |
| VS Code | Writing and managing the SQL project |
| Git & GitHub | Version control and project hosting |

## 🧩 Database Design

The database contains four related tables:

```mermaid
flowchart LR
    C["👤 Customers"] -->|places| O["🧾 Orders"]
    O -->|contains| D["📋 Order Details"]
    P["📦 Products"] -->|added to| D

    classDef box fill:#e8f1ff,stroke:#2563eb,stroke-width:2px,color:#111
    class C,O,D,P box
```

## 🚀 How to Run the Project

### Requirements

- MySQL Server
- MySQL Workbench or another MySQL client

### Option 1: Run with MySQL Workbench

1. Open MySQL Workbench and connect to your local MySQL server.
2. Select **File → Open SQL Script**.
3. Open `DataDigger.sql`.
4. Execute the script using the lightning button.

### Option 2: Run from the MySQL Command Line

If the project folder is already on your computer, open MySQL and run the SQL file using its full path:

```sql
source D:/SQL/Data_Digger/DataDigger.sql
```

> Change the path if your `DataDigger.sql` file is saved in a different folder.

### Verify the Database

After running the script, execute:

```sql
USE Data_Digger;
SHOW TABLES;
```

The database should contain these four tables:

```text
customers
orderdetails
orders
products
```

> **Note:** Run the script from top to bottom. The script includes table cleanup commands, so running it again may drop and recreate existing project tables and data.

## 📊 Sample SQL Analysis

The project includes queries for business-style data analysis.

### 1. Calculate Total Revenue

```sql
SELECT SUM(TotalAmount) AS Total_Revenue
FROM orders;
```

| Total Revenue |
|---:|
| 13,200.00 |

### 2. Find Products Within a Price Range

```sql
SELECT *
FROM products
WHERE Price BETWEEN 500 AND 2000;
```

### 3. Find the Top 3 Most Ordered Products

```sql
SELECT
    p.ProductName,
    SUM(od.Quantity) AS Total_Quantity
FROM orderdetails od
JOIN products p
    ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;
```

The sample data identifies **Mouse** as the most ordered product, with **5 units**.

### 4. Calculate Order Statistics

```sql
SELECT MAX(TotalAmount) AS Highest_Amount FROM orders;
SELECT MIN(TotalAmount) AS Lowest_Amount FROM orders;
SELECT AVG(TotalAmount) AS Average_Amount FROM orders;
```

### 5. Count How Many Times a Product Was Sold

```sql
SELECT
    p.ProductName,
    COUNT(od.OrderDetailID) AS Times_Sold
FROM products p
JOIN orderdetails od
    ON p.ProductID = od.ProductID
WHERE p.ProductID = 202
GROUP BY p.ProductID, p.ProductName;
```

In the sample output, **Mouse** appears in **2 order-detail records**.

## 🔄 SQL Concepts Practised

| SQL Concept | Purpose |
|---|---|
| `CREATE DATABASE`, `CREATE TABLE` | Database and table creation |
| `PRIMARY KEY`, `FOREIGN KEY` | Defining table relationships |
| `ON DELETE CASCADE` | Maintaining related-record consistency |
| `INSERT INTO` | Adding records |
| `SELECT`, `WHERE` | Retrieving and filtering data |
| `UPDATE`, `DELETE` | Modifying and removing records |
| `ORDER BY`, `LIMIT` | Sorting and limiting results |
| `BETWEEN`, `CURDATE()`, `INTERVAL` | Filtering by ranges and dates |
| `SUM()`, `COUNT()`, `AVG()`, `MAX()`, `MIN()` | Aggregate analysis |
| `JOIN`, `GROUP BY` | Combining and grouping data |

## 🗑️ Delete Operations & Cascade Effect

The project demonstrates deleting customer, order, and out-of-stock product records.

For example, when a parent record is deleted, `ON DELETE CASCADE` automatically deletes related child records where the foreign key is configured with that rule.

## 📁 Project Structure

```text
Data_Digger/
│
├── DataDigger.sql    # Main SQL script
├── output.txt        # SQL execution output
└── README.md         # Project documentation
```

## 🔮 Future Improvements

- [ ] Add database views for sales reports
- [ ] Create stored procedures for order management
- [ ] Add triggers for automatic stock updates
- [ ] Add indexes to improve query performance
- [ ] Connect the database with a Python or PHP application

## 👩‍💻 Author

**Jenisha Ramani**

Data Science & AI/ML Learner

---

**Thanks for visiting DataDigger!** ⭐

If you find this project useful, consider giving the repository a star.
