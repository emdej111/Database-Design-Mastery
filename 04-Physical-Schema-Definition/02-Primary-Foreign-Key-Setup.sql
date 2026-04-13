/*
===============================================================================
FILE NAME:    02-Primary-Foreign-Key-Setup.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Enforcing relational integrity through PK and FK constraints.
===============================================================================
1. GOAL:       Establish reliable links between Orders, Customers, and Products.
2. TABLES:     dbo.Orders, dbo.Customers, dbo.OrderDetails.
3. LOGIC:      - Define Primary Keys for unique row identification.
               - Implement Foreign Keys with 'ON DELETE NO ACTION' to prevent
                 accidental data loss of historical orders.
===============================================================================
*/

-- 1. Create Customers Table
CREATE TABLE dbo.Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY, -- The unique 'Social Security Number' of a customer
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL        -- UNIQUE ensures no two customers have the same email
);

-- 2. Create Orders Table (The Header)
CREATE TABLE dbo.Orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,    -- Unique ID for the whole invoice
    customer_id INT NOT NULL,                  -- Links to Customers table
    order_date DATETIME DEFAULT GETDATE(),     -- Automatically sets today's date
    -- Relationship: Orders must belong to an existing Customer
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (customer_id)
        REFERENCES dbo.Customers(customer_id)
        ON DELETE NO ACTION                   -- Prevents deleting customers who have orders
);

-- 3. Create OrderDetails Table (The Line Items)
-- This table links Orders and Products (N:M relationship resolution)
CREATE TABLE dbo.OrderDetails (
    order_detail_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,
    -- Link to the Order Header
    CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (order_id)
        REFERENCES dbo.Orders(order_id)
        ON DELETE CASCADE,                    -- If an Order is deleted, its items are also deleted
    -- Link to the Product Catalog
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (product_id)
        REFERENCES dbo.Products(product_id)
        ON DELETE NO ACTION                   -- Prevents deleting a product that was already sold
);

-- 4. LOGIC SUMMARY:
-- - PK (Primary Key): Ensures every single row can be uniquely identified.
-- - FK (Foreign Key): Ensures an Order cannot exist without a valid Customer.
-- - ON DELETE NO ACTION: Protects historical sales data from accidental deletion.
