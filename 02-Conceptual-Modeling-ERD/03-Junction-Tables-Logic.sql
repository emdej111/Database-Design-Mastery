/*
===============================================================================
FILE NAME:    03-Junction-Tables-Logic.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         14-04-2026
DESCRIPTION:  Resolving Many-to-Many relationships using Associative Entities.
===============================================================================
1. GOAL:       Break down N:M relationships into two 1:N relationships.
2. TASK:       Design the 'OrderDetails' table as a bridge between Orders and Products.
3. LOGIC:      Store line-item specific data (Quantity, UnitPrice) in the junction table.
===============================================================================
*/

-- NOTE: This is the conceptual draft of the junction table. In the final schema
-- (00-Create-Database.sql) it is called OrderDetails and has no discount_amount.
-- To run this draft, the Orders and Products tables must already exist.

-- 1. CLEANUP (Optional: ensures a fresh start during testing)
-- DROP TABLE IF EXISTS Order_Items;

-- 2. CORE TABLE DEFINITION
CREATE TABLE Order_Items (
    order_item_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL
        CONSTRAINT CK_OrderItems_Quantity     
        CHECK (quantity > 0),
    unit_price_at_sale DECIMAL(10, 2) NOT NULL 
        CONSTRAINT CK_OrderItems_Price 
        CHECK (unit_price_at_sale >= 0),
    discount_amount DECIMAL(10, 2) DEFAULT 0.00,
    created_at DATETIME DEFAULT GETDATE(),

-- 3. INTEGRITY CONSTRAINTS
    CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT FK_OrderItems_Products FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
        ON DELETE NO ACTION
);

-- 4. PERFORMANCE OPTIMIZATION
-- Indexing the Foreign Key to speed up lookups for specific Order IDs
CREATE INDEX IX_OrderItems_OrderID ON Order_Items(order_id);

-- 5. LOGIC SUMMARY:
-- This table serves as an 'Associative Entity'. It ensures data normalization
-- by breaking the N:M relationship and preserving the historical integrity
-- of prices and quantities at the moment of the transaction.
