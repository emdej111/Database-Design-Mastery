/*
===============================================================================
FILE NAME:    00-Create-Database.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         26-12-2026
DESCRIPTION:  Creating the complete SmartInventory database with one script.
===============================================================================
1. GOAL:       Build the final schema that is the result of phases 01 to 06.
2. TABLES:     dbo.Categories, dbo.Suppliers, dbo.Customers, dbo.Products,
               dbo.Inventory, dbo.Orders, dbo.OrderDetails.
3. LOGIC:      - Drop and create the database, so the script can be repeated.
               - Create the parent tables first, because a FOREIGN KEY can only
                 reference a table that already exists.
               - Deduct the stock with a trigger when an order is shipped.
WARNING:       An existing SmartInventory database is deleted with all its data.
===============================================================================
*/

-- STEP 1: Drop the old database and create a new one
USE master; -- a database cannot be dropped while this session is using it
GO

-- DROP DATABASE fails while anyone is connected, so other sessions are closed first
IF DB_ID(N'SmartInventory') IS NOT NULL
    ALTER DATABASE SmartInventory SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

DROP DATABASE IF EXISTS SmartInventory;
CREATE DATABASE SmartInventory;
GO

USE SmartInventory;
GO

-- STEP 2: Create the tables that do not depend on any other table
CREATE TABLE dbo.Categories (
    category_id INT IDENTITY(1,1)
        CONSTRAINT PK_Categories PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Categories_Name UNIQUE, -- the same category must not be entered twice
    description NVARCHAR(MAX) NULL
);

CREATE TABLE dbo.Suppliers (
    supplier_id INT IDENTITY(1,1)
        CONSTRAINT PK_Suppliers PRIMARY KEY,
    company_name NVARCHAR(100) NOT NULL,
    contact_email NVARCHAR(100) NOT NULL,     -- needed to reorder products that are low on stock
    lead_time_days SMALLINT NOT NULL
        CONSTRAINT CK_Suppliers_LeadTime CHECK (lead_time_days >= 0)
);

CREATE TABLE dbo.Customers (
    customer_id INT IDENTITY(1,1)
        CONSTRAINT PK_Customers PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    email NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Customers_Email UNIQUE  -- UNIQUE also creates an index, so no extra index is needed
);

-- STEP 3: Create Products (needs Categories and Suppliers)
CREATE TABLE dbo.Products (
    product_id INT IDENTITY(1,1)
        CONSTRAINT PK_Products PRIMARY KEY,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,                 -- every product has one primary supplier
    sku NVARCHAR(50) NOT NULL
        CONSTRAINT UQ_Products_SKU UNIQUE,
    product_name NVARCHAR(100) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL         -- the current price, the price at time of sale is in OrderDetails
        CONSTRAINT CK_Products_UnitPrice CHECK (unit_price > 0),
    reorder_level SMALLINT NOT NULL           -- a threshold for reordering, NOT the current stock
        CONSTRAINT DF_Products_ReorderLevel DEFAULT 10
        CONSTRAINT CK_Products_ReorderLevel CHECK (reorder_level >= 0),
    is_active BIT NOT NULL
        CONSTRAINT DF_Products_IsActive DEFAULT 1,
    CONSTRAINT FK_Products_Categories FOREIGN KEY (category_id)
        REFERENCES dbo.Categories (category_id),
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (supplier_id)
        REFERENCES dbo.Suppliers (supplier_id)
);

-- STEP 4: Create Inventory (needs Products) and Orders (needs Customers)
CREATE TABLE dbo.Inventory (
    inventory_id INT IDENTITY(1,1)
        CONSTRAINT PK_Inventory PRIMARY KEY,
    product_id INT NOT NULL
        CONSTRAINT UQ_Inventory_Product UNIQUE, -- UNIQUE on the FOREIGN KEY makes the relationship 1:1
    quantity_on_hand INT NOT NULL
        CONSTRAINT DF_Inventory_Quantity DEFAULT 0
        CONSTRAINT CK_Inventory_Quantity CHECK (quantity_on_hand >= 0), -- the last guard against overselling
    warehouse_bin_location NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Inventory_Products FOREIGN KEY (product_id)
        REFERENCES dbo.Products (product_id)
        ON DELETE NO ACTION
);

CREATE TABLE dbo.Orders (
    order_id INT IDENTITY(1,1)
        CONSTRAINT PK_Orders PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL
        CONSTRAINT DF_Orders_OrderDate DEFAULT GETDATE(),
    status NVARCHAR(20) NOT NULL              -- NOT NULL is needed, because a CHECK lets NULL through
        CONSTRAINT DF_Orders_Status DEFAULT 'Pending'
        CONSTRAINT CK_Orders_Status_Allowed
        CHECK (status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled')),
    created_at DATETIME2 NOT NULL
        CONSTRAINT DF_Orders_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (customer_id)
        REFERENCES dbo.Customers (customer_id)
        ON DELETE NO ACTION                   -- a customer with orders cannot be deleted
);

-- STEP 5: Create OrderDetails (needs Orders and Products)
CREATE TABLE dbo.OrderDetails (
    order_detail_id INT IDENTITY(1,1)
        CONSTRAINT PK_OrderDetails PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL
        CONSTRAINT CK_OrderDetails_Quantity CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL         -- copied at time of sale, so later price changes do not rewrite history
        CONSTRAINT CK_OrderDetails_UnitPrice CHECK (unit_price >= 0),
    CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (order_id)
        REFERENCES dbo.Orders (order_id)
        ON DELETE CASCADE,                    -- order lines have no meaning without their order
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (product_id)
        REFERENCES dbo.Products (product_id)
        ON DELETE NO ACTION                   -- a product that was already sold cannot be deleted
);

-- STEP 6: Index the FOREIGN KEY columns used in JOINs
-- SQL Server creates an index for PRIMARY KEY and UNIQUE, but not for FOREIGN KEY
CREATE INDEX IX_Products_CategoryID ON dbo.Products (category_id);
CREATE INDEX IX_Products_SupplierID ON dbo.Products (supplier_id);
CREATE INDEX IX_Orders_CustomerID ON dbo.Orders (customer_id);
CREATE INDEX IX_OrderDetails_OrderID ON dbo.OrderDetails (order_id);
CREATE INDEX IX_OrderDetails_ProductID ON dbo.OrderDetails (product_id);
GO

-- STEP 7: Create the trigger that deducts the stock when an order is shipped
CREATE TRIGGER dbo.trg_Orders_DeductStock
ON dbo.Orders
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Only these status changes are allowed. Without this rule an order could go
    -- Shipped -> Pending -> Shipped and its stock would be deducted twice.
    IF EXISTS (
        SELECT 1
        FROM inserted i     -- rows after the change
        LEFT JOIN deleted d -- the same rows before the change, empty for a new order
            ON i.order_id = d.order_id
        WHERE (d.order_id IS NULL AND i.status <> 'Pending')
           OR (d.status <> i.status
               AND NOT (d.status = 'Pending' AND i.status IN ('Shipped', 'Cancelled'))
               AND NOT (d.status = 'Shipped' AND i.status = 'Delivered'))
    )
        THROW 50001, 'Invalid order status change. Allowed: new order = Pending, Pending -> Shipped or Cancelled, Shipped -> Delivered.', 1;

    -- One UPDATE can ship many orders, so the quantities are summed per product
    DECLARE @Shipped TABLE (
        product_id INT PRIMARY KEY,
        quantity INT NOT NULL
    );

    INSERT INTO @Shipped (product_id, quantity)
    SELECT od.product_id,
           SUM(od.quantity)
    FROM inserted i
    JOIN deleted d
        ON i.order_id = d.order_id
    JOIN dbo.OrderDetails od
        ON i.order_id = od.order_id
    WHERE i.status = 'Shipped'
      AND d.status <> 'Shipped' -- only orders that have just been shipped
    GROUP BY od.product_id;

    -- Without this check the UPDATE below would silently skip a product with no Inventory row
    IF EXISTS (
        SELECT 1
        FROM @Shipped s
        WHERE NOT EXISTS (
            SELECT 1
            FROM dbo.Inventory inv
            WHERE inv.product_id = s.product_id
        )
    )
        THROW 50002, 'Order cannot be shipped: a product has no Inventory row.', 1;

    -- If there is not enough stock, CK_Inventory_Quantity cancels the whole status change
    UPDATE inv
    SET quantity_on_hand = inv.quantity_on_hand - s.quantity
    FROM dbo.Inventory inv
    JOIN @Shipped s
        ON inv.product_id = s.product_id;
END;
GO

-- STEP 8: Check the result (expected: 7 tables)
SELECT t.name AS TableName,
       (SELECT COUNT(*) FROM sys.columns c WHERE c.object_id = t.object_id) AS ColumnCount,
       (SELECT COUNT(*) FROM sys.foreign_keys fk WHERE fk.parent_object_id = t.object_id) AS ForeignKeys,
       (SELECT COUNT(*) FROM sys.check_constraints cc WHERE cc.parent_object_id = t.object_id) AS CheckConstraints
FROM sys.tables t
ORDER BY t.create_date, t.object_id;
GO

/* LOGIC EXPLANATION:
   1. ORDER OF CREATION: Categories, Suppliers and Customers have no FOREIGN KEY, so
      they are created first. OrderDetails is last, because it needs Orders and Products.
   2. STOCK vs. THRESHOLD: Inventory.quantity_on_hand is the real stock and
      Products.reorder_level only says when to reorder.
   3. TRIGGER: A FOREIGN KEY and a CHECK can reject data, but they cannot change
      another table. "Shipped decreases the stock" needs a trigger.
   4. ONE TRANSACTION: The trigger runs inside the transaction of the UPDATE that fired
      it, so the new status and the new stock are saved together or not at all.
   5. NO TOTAL_AMOUNT: The order total is calculated from OrderDetails, so it can never
      be different from the order lines. */
