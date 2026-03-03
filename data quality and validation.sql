

   Q1. Define Data Quality in the context of ETL pipelines.
   Why is it more than just data cleaning?
   
   Data Quality in ETL refers to ensuring that data is accurate,
   complete, consistent, valid, and reliable throughout the
   extraction, transformation, and loading process.

   It is more than just cleaning because it includes validation,
   business rule enforcement, consistency checks, referential
   integrity, duplication handling, and continuous monitoring.




   Q2. Explain why poor data quality leads to misleading
   dashboards and incorrect decisions.

   Poor data quality results in incorrect aggregations,
   inaccurate KPIs, wrong trends, and biased analysis.
   This leads to misleading dashboards, incorrect forecasts,
   and poor business decisions.
   



   Q3. What is duplicate data? Explain three causes in ETL pipelines.

   Duplicate data refers to repeated records representing
   the same real-world entity.

   Causes:
   1. Multiple data sources sending the same records.
   2. ETL job reprocessing without proper checks.
   3. Missing unique constraints or business keys.
   



   Q4. Differentiate between exact, partial, and fuzzy duplicates.

   Exact duplicates:
   - All column values are identical.

   Partial duplicates:
   - Some fields match but others differ.

   Fuzzy duplicates:
   - Slight variations in values (e.g., name spelling).





   Q5. Why should data validation be performed during
   transformation rather than after loading?

   Validation during transformation prevents bad data
   from entering the warehouse. It ensures errors are
   caught early, reducing rework and maintaining integrity.
   



   Q6. Explain how business rules help in validating data accuracy.
   Give an example.

   Business rules define acceptable values and logic.

   Example:
   - Quantity must be greater than 0.
   - Transaction amount must equal Quantity × Unit Price.

   These rules ensure accuracy and consistency.




DROP TABLE IF EXISTS Sales_Transactions;

CREATE TABLE Sales_Transactions (
    Txn_ID INT PRIMARY KEY,
    Customer_ID VARCHAR(10),
    Customer_Name VARCHAR(100),
    Product_ID VARCHAR(10),
    Quantity INT,
    Txn_Amount INT,
    Txn_Date DATE,
    City VARCHAR(50)
);



INSERT INTO Sales_Transactions VALUES
(201, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(202, 'C102', 'Anjali Rao', 'P12', 1, 1500, '2025-12-01', 'Bengaluru'),
(203, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(204, 'C103', 'Suresh Iyer', 'P13', 3, 6000, '2025-12-02', 'Chennai'),
(205, 'C104', 'Neha Singh', 'P14', NULL, 2500, '2025-12-02', 'Delhi'),
(206, 'C105', 'N/A', 'P15', 1, NULL, '2025-12-03', 'Pune'),
(207, 'C106', 'Amit Verma', 'P16', 1, 1800, NULL, 'Pune'),
(208, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai');



   Q7. List all duplicate business keys and their counts
   Business Key: (Customer_ID + Product_ID + Txn_Date + Txn_Amount)


SELECT 
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount,
    COUNT(*) AS Duplicate_Count
FROM Sales_Transactions
GROUP BY Customer_ID, Product_ID, Txn_Date, Txn_Amount
HAVING COUNT(*) > 1;

Q8. Enforcing Referential Integrity
   Assume Customers_Master table
   
DROP TABLE IF EXISTS Customers_Master;

CREATE TABLE Customers_Master (
    CustomerID VARCHAR(10) PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO Customers_Master VALUES
('C101', 'Rahul Mehta', 'Mumbai'),
('C102', 'Anjali Rao', 'Bengaluru'),
('C103', 'Suresh Iyer', 'Chennai'),
('C104', 'Neha Singh', 'Delhi');


/* Identify Customer_IDs in Sales_Transactions
   that do NOT exist in Customers_Master */

SELECT s.Customer_ID
FROM Sales_Transactions s
LEFT JOIN Customers_Master c
ON s.Customer_ID = c.CustomerID
WHERE c.CustomerID IS NULL;