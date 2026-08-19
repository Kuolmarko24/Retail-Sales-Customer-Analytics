/*
=========================================================
Project: Retail Sales & Customer Analytics
Database: Northwind_Retail_Analytics
Purpose: Database and table creation
=========================================================
*/

CREATE DATABASE Northwind_Retail_Analytics;

USE Northwind_Retail_Analytics;

CREATE TABLE categories(
	categoryID int primary key,
	categoryName varchar(100) NOT NULL,
	description varchar(500)
);


CREATE TABLE customers(
	customerID varchar(10) PRIMARY KEY,
	companyName varchar(100) NOT NULL,
	contactName varchar(100),
	contactTitle varchar(100),
	city varchar(50),
	country varchar(50)
);

CREATE TABLE employees(
	employeeID INT PRIMARY KEY,
	employeeName VARCHAR(100) NOT NULL,
	title VARCHAR(100),
	city VARCHAR(50),
	country VARCHAR(50),
	reportsTo INT
);

CREATE TABLE shippers(
	shipperID INT PRIMARY KEY,
	companyName varchar(100) NOT NULL
);

CREATE TABLE products(
	productID INT PRIMARY KEY,
	productName VARCHAR(100) NOT NULL,
	quantityPerUnit VARCHAR(100),
	unitPrice DECIMAL(10,2),
	discontinued BIT,
	categoryID INT
);

CREATE TABLE orders(
	orderID INT PRIMARY KEY,
	customerID VARCHAR(10),
	employeeID INT,
	orderDate DATE,
	requiredDate DATE,
	shippedDate DATE,
	shipperID INT,
	freight DECIMAL(10,2)
);

CREATE TABLE order_details
(
    orderID INT,
    productID INT,
    unitPrice DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),

    PRIMARY KEY (orderID, productID)
);

select * from customers;
select count(*) as TotalCustomers from customers;
SELECT
    customerID,
    COUNT(*) AS RecordCount
FROM customers
GROUP BY customerID
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS MissingCustomerID
FROM customers
WHERE customerID IS NULL
   OR LTRIM(RTRIM(customerID)) = '';


SELECT
    SUM(CASE WHEN companyName IS NULL OR LTRIM(RTRIM(companyName)) = '' THEN 1 ELSE 0 END) AS MissingCompanyName,
    SUM(CASE WHEN contactName IS NULL OR LTRIM(RTRIM(contactName)) = '' THEN 1 ELSE 0 END) AS MissingContactName,
    SUM(CASE WHEN city IS NULL OR LTRIM(RTRIM(city)) = '' THEN 1 ELSE 0 END) AS MissingCity,
    SUM(CASE WHEN country IS NULL OR LTRIM(RTRIM(country)) = '' THEN 1 ELSE 0 END) AS MissingCountry
FROM customers;