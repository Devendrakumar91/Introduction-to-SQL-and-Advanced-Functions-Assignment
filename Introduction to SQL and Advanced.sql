Question 1 : Explain the fundamental differences between DDL, DML, and DQL commands in SQL. Provide one example for each type of command.

Ans- 1. DDL (Data Definition Language)
The Architect: DDL commands are used to define or modify the structure and schema of your database. When you use DDL, you aren't changing the data itself; you are changing the "container" that holds the data. Changes made with DDL are usually auto-committed (saved permanently) right away.

Key Operations: CREATE, ALTER, DROP, TRUNCATE.

Example: CREATE TABLE Employees (ID int, Name varchar(255)); (This builds the table structure).

2. DML (Data Manipulation Language)
The File Clerk: DML commands are used to modify the data stored within the tables. This is where you add, change, or delete the actual records. Unlike DDL, these changes can often be rolled back (undone) before they are committed.

Key Operations: INSERT, UPDATE, DELETE.

Example: INSERT INTO Employees (ID, Name) VALUES (1, 'Alice'); (This adds a specific person to the table).

3. DQL (Data Query Language)
The Researcher: DQL is solely focused on retrieving data. It doesn't change the structure or the data itself; it just fetches the information so you can see it. While some categorize it under DML, it is technically its own category because its primary purpose is "Selection."

Key Operation: SELECT.

Example: SELECT Name FROM Employees WHERE ID = 1; (This retrieves Alice's name).

Question 2 : What is the purpose of SQL constraints? Name and describe three common types of constraints, providing a simple scenario where each would be useful.
Ans:- Think of SQL constraints as the "rules of the house." Their primary purpose is to ensure Data Integrity. Without them, your database could quickly become a chaotic mess of duplicate IDs, empty required fields, and nonsensical dates.

By enforcing these rules at the database level, you guarantee that the data remains accurate, reliable, and consistent, regardless of how a user or application tries to input it.

1. PRIMARY KEY
This constraint uniquely identifies each record in a table. It ensures that no two rows have the same identifier and that the identifier is never "null" (empty).

The Rule: Uniqueness + Not Null.

Scenario: Imagine a Student Enrollment system. You apply a PRIMARY KEY to the Student_ID column. This prevents two students from accidentally having the same ID number and ensures every student must have an ID to be in the system.

2. NOT NULL
By default, columns can hold empty values. The NOT NULL constraint forces a column to always contain a value. You cannot insert or update a record without providing data for this specific field.

The Rule: No empty values allowed.

Scenario: In an E-commerce App, you would apply NOT NULL to the Email_Address column during registration. You can't contact a customer or send receipts without an email, so the database rejects any attempt to create an account that leaves that field blank.

3. FOREIGN KEY
This constraint is used to link two tables together. It ensures that a value in one table matches a value in another, maintaining what we call Referential Integrity.

The Rule: The value must exist in the parent table.

Scenario: In a Library System, you have a Books table and an Authors table. You would put a FOREIGN KEY on the Author_ID in the Books table. This prevents someone from adding a book credited to an "Author ID #99" if that author doesn't actually exist in your database.

Question 3 : Explain the difference between LIMIT and OFFSET clauses in SQL. How would you use them together to retrieve the third page of results, assuming each page has 10 records?

Ans:- 1. The Definitions 

LIMIT (The Window Size)
The LIMIT clause specifies the maximum number of rows you want the database to return. It tells the system, "Stop once you’ve given me $X$ records."Example: LIMIT 10 means "Give me no more than 10 rows."

OFFSET (The Starting Point)The OFFSET clause tells the database how many rows to skip before it starts returning results. It essentially moves the starting line further down the list.Example: OFFSET 20 means "Skip the first 20 rows and start with the 21st."

2. Using Them for Pagination 

To get a specific "page" of results, you use a simple formula:
LIMIT = Page Size
OFFSET = (Page Number - 1) * Page Size
The Scenario: Fetching the Third Page
If each page has 10 records, here is how the math works for the third page:
Page 1: Rows 1–10 (Skip 0)
Page 2: Rows 11–20 (Skip 10)
Page 3: Rows 21–30 (Skip 20)

SQL Formula 
SELECT * FROM Products
ORDER BY ProductID
LIMIT 10 OFFSET 20;

Question 4 : What is a Common Table Expression (CTE) in SQL, and what are its main benefits? Provide a simple SQL example demonstrating its usage.

Ans:- Common Table Expression (CTE) as a temporary, named result set that exists only for the duration of a single query. If a standard subquery is like a sticky note tucked inside a book, a CTE is like a neatly labeled bookmark that defines a specific chapter before you start reading.

In SQL, you define a CTE using the WITH clause.

Why Use a CTE? (Main Benefits)
- Improved Readability: Instead of nesting subqueries deep inside each other (which can look like "code spaghetti"), you define the CTE at the top. This makes the main query much cleaner.
- Logical Organization: It allows you to break a complex report into smaller, logical steps. You can even reference one CTE inside another.
- Recursion: CTEs have a superpower called "Recursive CTEs," which allow a query to call itself. This is essential for querying hierarchical data, like an org chart or a folder structure.
- Reusability: You can reference the same CTE multiple times within the same query without rewriting the logic.

Simple Example: Calculating High-Earners
Imagine you want to find all employees who earn more than the average salary. Without a CTE, you'd have to put a subquery in your WHERE clause. With a CTE, it looks like this:
-- Define the CTE
WITH AverageSalaryCTE AS (
    SELECT AVG(Salary) as AvgSal
    FROM Employees
)

-- Use the CTE in your main query
SELECT Name, Salary
FROM Employees, AverageSalaryCTE
WHERE Salary > AverageSalaryCTE.AvgSal;

Question 5 : Describe the concept of SQL Normalization and its primary goals. Briefly explain the first three normal forms (1NF, 2NF, 3NF).
Ans:- Normalization as the process of tidying up a messy closet. Instead of throwing everything (shoes, hats, coats) into one giant pile where things get lost or damaged, you organize them into specific bins and shelves.

In database terms, normalization is the process of organizing data to reduce redundancy (repeating the same info) and improve data integrity (keeping info accurate).

The Primary Goals
- Eliminate Redundant Data: Why store a customer's address five times if they placed five orders? Store it once.

- Ensure Logical Dependencies: Data should only be stored where it logically belongs.

- Prevent Anomalies: It prevents "Update Anomalies" (forgetting to change the address in all five spots), "Delete Anomalies" (losing a customer's info just because you deleted their only order), and "Insert Anomalies.

The First Three Normal Forms (1NF, 2NF, 3NF)
Database experts often use the phrase: "The data must depend on the key, the whole key, and nothing but the key, so help me Codd." Here is how you get there:
1. First Normal Form (1NF): Atomic Values

A table is in 1NF if every cell contains only one single (atomic) value, and there are no repeating groups or lists.
- The Rule: No comma-separated values in a cell. Each row and column intersection must have one value.
- Scenario: If a "Hobbies" column says "Hiking, Swimming," you must split those into separate rows or a separate table.

2. Second Normal Form (2NF): No Partial Dependencies

- To reach 2NF, the table must first be in 1NF. Additionally, all non-key columns must depend on the entire primary key.
- The Rule: This usually applies to tables with "Composite Keys" (keys made of two or more columns). You shouldn't have data in the table that only relates to part of that key.
- Scenario: In a ProductOrders table with a key of (OrderID, ProductID), the UnitPrice depends on the ProductID, not the OrderID. Therefore, UnitPrice should move to a separate Products table.

3. Third Normal Form (3NF): No Transitive Dependencies

- To reach 3NF, the table must be in 2NF. Additionally, non-key columns should not depend on other non-key columns.
- The Rule: Data should only depend on the Primary Key, not on another "middleman" column.
- Scenario: In an Employees table, you have EmployeeID (Key), DepartmentName, and DepartmentLocation. The location depends on the Department Name, not the Employee. To reach 3NF, you move Department info to its own table.

Question 6 :- 
Ans:- -- Step 1: Create and use the Database
CREATE DATABASE ECommerceDB;
USE ECommerceDB;

-- Step 2: Create Tables with Constraints
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT,
    Price DECIMAL(10, 2) NOT NULL,
    StockQuantity INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Inserting into Categories
INSERT INTO Categories (CategoryID, CategoryName) VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods'),
(4, 'Apparel');

-- Inserting into Products
INSERT INTO Products (ProductID, ProductName, CategoryID, Price, StockQuantity) VALUES
(101, 'Laptop Pro', 1, 1200.00, 50),
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75.00, 80),
(105, 'Novel: The Great SQL', 2, 25.00, 120),
(106, 'Wireless Earbuds', 1, 150.00, 100),
(107, 'Blender X', 3, 120.00, 60),
(108, 'T-Shirt Casual', 4, 20.00, 300);

-- Inserting into Customers
INSERT INTO Customers (CustomerID, CustomerName, Email, JoinDate) VALUES
(1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@example.com', '2021-04-26');

-- Inserting into Orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1001, 1, '2023-04-26', 1245.50),
(1002, 2, '2023-10-12', 99.99),
(1003, 1, '2023-07-01', 145.00),
(1004, 3, '2023-01-14', 150.00),
(1005, 2, '2023-09-24', 120.00),
(1006, 1, '2023-06-19', 20.00);

SELECT c.CustomerName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

Question 7 : 
Ans:- To generate this report, we need to use a LEFT JOIN. This ensures that all customers from the Customers table are included, even if they don't have a matching record in the Orders table.

We also use the COALESCE function (or IFNULL depending on your SQL flavor) to convert the NULL values for non-ordering customers into a clean 0

SELECT 
    c.CustomerName, 
    c.Email, 
    COUNT(o.OrderID) AS TotalNumberOfOrders
FROM 
    Customers c
LEFT JOIN 
    Orders o ON c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID, 
    c.CustomerName, 
    c.Email
ORDER BY 
    c.CustomerName;


Question 8 : Retrieve Product Information with Category: Write a SQL query to display the ProductName, Price, StockQuantity, and CategoryName for all products. Order the results by CategoryName and then ProductName alphabetically

Ans:- To retrieve this information, you will need to perform an INNER JOIN between the Products and Categories tables. This combines the rows from both tables where the CategoryID matches.

SELECT 
    p.ProductName, 
    p.Price, 
    p.StockQuantity, 
    c.CategoryName
FROM 
    Products p
INNER JOIN 
    Categories c ON p.CategoryID = c.CategoryID
ORDER BY 
    c.CategoryName ASC, 
    p.ProductName ASC;

Question 9 : Write a SQL query that uses a Common Table Expression (CTE) and a Window Function (specifically ROW_NUMBER() or RANK()) to display the CategoryName, ProductName, and Price for the top 2 most expensive products in each CategoryName.

Ans:- 
WITH RankedProducts AS (
    SELECT 
        c.CategoryName, 
        p.ProductName, 
        p.Price,
        -- Generate a rank for each product within its own category
        RANK() OVER (PARTITION BY c.CategoryName ORDER BY p.Price DESC) as PriceRank
    FROM 
        Products p
    JOIN 
        Categories c ON p.CategoryID = c.CategoryID
)
-- Filter the results to only show the top 2 from each category
SELECT 
    CategoryName, 
    ProductName, 
    Price
FROM 
    RankedProducts
WHERE 
    PriceRank <= 2
ORDER BY 
    CategoryName, 
    Price DESC;

Question 10 : You are hired as a data analyst by Sakila Video Rentals, a global movie rental company. The management team is looking to improve decision-making by analyzing existing customer, rental, and inventory data.
Using the Sakila database, answer the following business questions to support key strategic initiatives.
Tasks & Questions:
1. Identify the top 5 customers based on the total amount they’ve spent. Include customer
name, email, and total amount spent.
2. Which 3 movie categories have the highest rental counts? Display the category name
and number of times movies from that category were rented.
3. Calculate how many films are available at each store and how many of those have
never been rented.
4. Show the total revenue per month for the year 2023 to analyze business seasonality.
5. Identify customers who have rented more than 10 times in the last 6 months.
Ans:- Since the standard Sakila sample database typically contains historical data from 2005-2006, I have written these queries to be dynamic (using CURRENT_DATE) so they work effectively for your current 2023-2026 reporting requirements.

Top 5 High-Value Customers
To find our biggest spenders, we join the customer table with the payment table.

SELECT 
    c.first_name, 
    c.last_name, 
    c.email, 
    SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
ORDER BY total_spent DESC
LIMIT 5;

Top 3 Most Popular Movie Categories
This query helps identify which genres drive the most foot traffic by joining the rental and category tables.

SELECT 
    cat.name AS category_name, 
    COUNT(r.rental_id) AS rental_count
FROM category cat
JOIN film_category fc ON cat.category_id = fc.category_id
JOIN inventory i ON fc.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY cat.name
ORDER BY rental_count DESC
LIMIT 3;

Inventory Health: Stock vs. Never Rented
This query uses a LEFT JOIN to find inventory items that have no corresponding entry in the rental table.

SELECT 
    i.store_id,
    COUNT(i.inventory_id) AS total_films_in_stock,
    SUM(CASE WHEN r.rental_id IS NULL THEN 1 ELSE 0 END) AS never_rented_count
FROM inventory i
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY i.store_id;

2023 Monthly Revenue (Seasonality Analysis)
By extracting the month from the payment date, we can see which times of year are most profitable.

SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS month, 
    SUM(amount) AS monthly_revenue
FROM payment
WHERE payment_date BETWEEN '2023-01-01' AND '2023-12-31'
GROUP BY month
ORDER BY month;

Frequent Renters (Last 6 Months)
This identifies our most loyal active users. I've used INTERVAL 6 MONTH to keep the query relative to the "current" date.

SELECT 
    c.first_name, 
    c.last_name, 
    c.email, 
    COUNT(r.rental_id) AS rental_count
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_date >= DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH)
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
HAVING rental_count > 10
ORDER BY rental_count DESC;
