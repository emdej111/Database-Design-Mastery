/*
===============================================================================
FILE NAME:    03-Check-Constraints-Integrity.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Adding domain-level integrity rules using CHECK constraints.
===============================================================================
1. GOAL:       Prevent invalid data entries at the source.
2. TABLES:     dbo.Products, dbo.Orders.
3. LOGIC:      - Add CHECK (UnitPrice > 0) to prevent negative pricing.
               - Add CHECK (StockLevel >= 0) to ensure inventory logic.
               - Use Default values for 'CreatedAt' timestamps.
===============================================================================
*/

-- 1. Enhancing Products Table with Safety Rules
-- We use ALTER TABLE because the table already exists from previous steps
ALTER TABLE dbo.Products
ADD
    -- Rule: Price must be a positive number
    CONSTRAINT CK_Products_UnitPrice_Positive
    CHECK (unit_price > 0),
    -- Rule: Stock cannot be a negative number (you can't have -5 items)
    CONSTRAINT CK_Products_StockLevel_NonNegative
    CHECK (reorder_level >= 0);

-- 2. Enhancing Orders Table with Timestamps and Status Rules
ALTER TABLE dbo.Orders
ADD
    -- Rule: Order status can only be one of these specific values
    status NVARCHAR(20) DEFAULT 'Pending'
    CONSTRAINT CK_Orders_Status_Allowed
    CHECK (status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled')),
    -- Default: Automatically record when the order was created
    created_at DATETIME2 DEFAULT SYSUTCDATETIME();

-- 3. LOGIC SUMMARY:
-- - CHECK Constraints: Act as "gatekeepers" that reject invalid data (like negative prices).
-- - IN Clause: Restricts the 'status' column to a predefined list of business states.
-- - SYSUTCDATETIME: Uses the highly precise UTC time to avoid timezone confusion.
