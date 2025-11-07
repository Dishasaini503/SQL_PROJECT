CREATE DATABASE onlinebookstore;
USE onlinebookstore;

CREATE TABLE Books(
	Book_ID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10,2),
    Stock INT
);

CREATE TABLE Customers(
	Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

CREATE TABLE Orders(
	Order_ID INT PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- Import Data into the Books table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customers.csv'
INTO TABLE Customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Customer_ID, Name, Email, Phone, City, Country);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Orders.csv'
INTO TABLE Orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount);

-- Retrieve all the books in the "fiction" genre:
SELECT *
FROM Books
WHERE Genre = "Fiction";

-- Find the books that published after the year 1950:
SELECT Book_ID,Title,Published_Year
FROM Books
WHERE Published_Year > 1950;

-- List all the customers from the canada:
SELECT Customer_ID, Name,Country
FROM Customers
WHERE country = "Canada";

-- Show orders placed in november 2023:
SELECT * 
FROM Orders
WHERE Order_Date BETWEEN "2023-11-01" AND "2023-11-30";

-- Retrieve the total stock of books available:
SELECT SUM(Stock) AS Total_Stock
FROM Books;

-- Find the details of most expensive books:
SELECT Book_ID, Title, Price
FROM Books
ORDER BY Price DESC
LIMIT 1;

-- Show all the customers who ordered more than 1 quantity  of a book:
SELECT c.Customer_ID, c.Name, o.Quantity
FROM Customers AS c
JOIN Orders AS o
ON c.Customer_ID = o.Customer_ID
WHERE o.Quantity > 1;

-- Retrieve all orders where the total amount exceed $20:
SELECT *
FROM Orders
WHERE Total_Amount > 20;

-- List all genre available in the books table:
SELECT DISTINCT Genre
FROM Books;

-- Find the book with the lowest stock:
SELECT *
FROM Books
ORDER BY Stock ASC
LIMIT 1; 

-- Calculate the Total revenue generated from all orders:
SELECT SUM(Total_Amount) AS Total_Revenue
FROM Orders;

-- ADVANCED QUESTIONS:
-- Retrieve the total number of books sold for each genre:
SELECT b.Genre, SUM(o.Quantity) AS Total_book_sold
FROM Books AS b
JOIN Orders AS o
ON b.Book_ID = o.Book_ID
GROUP BY b.Genre;

-- Finhd the average price of books in the "Fantasy" genre:
SELECT AVG(Price) AS Average_price
FROM Books
WHERE Genre = "Fantasy";

-- List customers who have placed at least 2 orders:
SELECT o.Customer_ID, c.Name, COUNT(o.Order_ID) 
FROM Orders AS o
JOIN Customers AS c
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name 
HAVING COUNT(Order_ID) >= 2;

-- Find the most frequantly ordered book:
SELECT b.Book_ID, b.Title, COUNT(o.Order_ID)
FROM Books AS b
JOIN Orders AS o
ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title
ORDER BY COUNT(Order_ID) DESC
LIMIT 1;

-- show the top 3 most expensive books of "Fantasy" Genre:
SELECT Book_ID, Title, Price
FROM Books
WHERE Genre = "Fantasy"
ORDER BY Price DESC
LIMIT 3;

-- Retrieve the total Quantity of books sold by each author:
SELECT b.Author, SUM(o.Quantity) AS Total_qty_sold
FROM Books AS b
JOIN Orders AS o
ON b.Book_ID = o.Book_ID
GROUP BY b.Author; 

-- List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.City, o.Total_Amount
FROM Customers AS c
JOIN Orders AS o
ON c.Customer_ID = o.Customer_ID
WHERE o.Total_Amount > 30;

-- find the customers who spent the most on orders:
SELECT c.Customer_ID, c.Name, SUM(o.Total_Amount)
FROM Customers AS c
JOIN Orders AS o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY SUM(o.Total_Amount) DESC
LIMIT 1;

-- Calculate the stock remaining after fulfilling all orders:
SELECT b.Book_ID, b.Title, b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_qty,
 b.stock - COALESCE(SUM(o.Quantity),0) AS Remaining_qty
 FROM Books AS b
 LEFT JOIN Orders AS o
 ON b.Book_ID = o.Book_ID
 GROUP BY b.Book_ID;
 





 






