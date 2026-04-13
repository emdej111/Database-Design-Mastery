/*
===============================================================================
FILE NAME:    03-Stored-Procedures-Design.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Encapsulating business logic within the database engine.
===============================================================================
1. GOAL:       Create reusable routines for common tasks like inventory updates.
2. TABLES:     dbo.Inventory, dbo.Products.
3. LOGIC:       - Develop 'sp_UpdateStock' to handle atomic increment/decrement.
               - Use input parameters to keep the application code lean.
===============================================================================
*/

-- 1. Create a Stored Procedure to update stock levels
-- This handles both adding new stock and deducting sold items
CREATE PROCEDURE dbo.sp_UpdateStock
    @ProductID INT,
    @QuantityChange INT  -- Use positive for new stock, negative for sales
AS
BEGIN
    -- SET NOCOUNT ON prevents extra result sets from interfering with Python
    SET NOCOUNT ON;

    -- Update the Inventory table based on the ProductID
    UPDATE dbo.Products
    SET reorder_level = reorder_level + @QuantityChange
    WHERE product_id = @ProductID;

    -- Logic check: We could add an IF statement here to alert if stock < 0
    PRINT 'Stock updated successfully for Product ID: ' + CAST(@ProductID AS NVARCHAR);
END;

-- 2. LOGIC SUMMARY:
-- - Encapsulation: The exact math (reorder_level + change) is hidden in the DB.
-- - Parameters: @ProductID and @QuantityChange make the routine reusable.
-- - Security: Users can be granted permission to run the procedure without
--   having direct UPDATE permissions on the Products table.
