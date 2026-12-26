/*
===============================================================================
FILE NAME:    03-Stored-Procedures-Design.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         23-04-2026
DESCRIPTION:  Encapsulating business logic within the database engine.
===============================================================================
1. GOAL:       Create reusable routines for common tasks like inventory updates.
2. TABLES:     dbo.Inventory, dbo.Products.
3. LOGIC:       - Develop 'sp_UpdateStock' to handle atomic increment/decrement.
               - Use input parameters to keep the application code lean.
===============================================================================
*/

-- 1. Create a Stored Procedure to update stock levels
-- This handles deliveries from suppliers and corrections. Sold items are deducted by
-- the trigger trg_Orders_DeductStock, so they must not be deducted here again.
CREATE PROCEDURE dbo.sp_UpdateStock
    @ProductID INT,
    @QuantityChange INT  -- Use positive for new stock, negative for damaged or lost items
AS
BEGIN
    -- SET NOCOUNT ON prevents extra result sets from interfering with Python
    SET NOCOUNT ON;

    -- Update the Inventory table based on the ProductID
    UPDATE dbo.Inventory
    SET quantity_on_hand = quantity_on_hand + @QuantityChange
    WHERE product_id = @ProductID;

    -- The CHECK constraint on Inventory rejects a change that would make the stock negative.
    -- @@ROWCOUNT is 0 after such an error, and also when the product has no Inventory row.
    IF @@ROWCOUNT = 1
        PRINT 'Stock updated successfully for Product ID: ' + CAST(@ProductID AS NVARCHAR(10));
    ELSE
        PRINT 'Stock was NOT updated for Product ID: ' + CAST(@ProductID AS NVARCHAR(10));
END;

-- 2. LOGIC SUMMARY:
-- - Encapsulation: The exact math (quantity_on_hand + change) is hidden in the DB.
-- - Parameters: @ProductID and @QuantityChange make the routine reusable.
-- - Security: Users can be granted permission to run the procedure without
--   having direct UPDATE permissions on the Inventory table.
