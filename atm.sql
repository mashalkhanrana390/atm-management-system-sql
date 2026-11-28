CREATE DATABASE ATM;
USE ATM;

CREATE TABLE Customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    pin INT,
    balance DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE Transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    type VARCHAR(20),
    amount DECIMAL(10,2),
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customers(id)
);

INSERT INTO Customers (name,pin,balance) VALUES
('Mashal Khan',123,50000),
('Hamza Azam',456,30000),
('Ali Khan',789,20000);

-- Check Customers
SELECT * FROM Customers;

-- Check PIN
SELECT * FROM Customers WHERE pin=123;

-- Check Balance
SELECT name,balance FROM Customers WHERE id=1;

-- Deposit Money
UPDATE Customers SET balance=balance+5000 WHERE id=1;
INSERT INTO Transactions (customer_id,type,amount)
VALUES (1,'Deposit',5000);

-- Withdraw Money
UPDATE Customers SET balance=balance-2000
WHERE id=1 AND balance>=2000;
INSERT INTO Transactions (customer_id,type,amount)
VALUES (1,'Withdraw',2000);

-- View Transactions
SELECT * FROM Transactions;

-- Search Customer
SELECT * FROM Customers WHERE name LIKE '%Mashal%';

-- Total Bank Balance
SELECT SUM(balance) AS Total_Balance FROM Customers;

-- Transaction Report
SELECT type,SUM(amount) AS Total
FROM Transactions GROUP BY type;

-- Delete Customer
DELETE FROM Customers WHERE id=3;