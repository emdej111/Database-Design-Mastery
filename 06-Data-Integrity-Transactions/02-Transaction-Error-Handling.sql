/*
===============================================================================
FILE NAME:    02-Transaction-Error-Handling.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         01-05-2026
DESCRIPTION:  Implementing TRY...CATCH logic with COMMIT and ROLLBACK.
===============================================================================
1. GOAL:       Ensure inventory stock and order records remain synchronized.
2. TABLES:     dbo.Orders, dbo.OrderDetails, dbo.Products.
3. LOGIC:      Wrap multiple DML statements in a transaction block. 
               If any step fails, ROLLBACK all changes to the last consistent state.
===============================================================================
*/

BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Create the Order Header
    INSERT INTO dbo.Orders (customer_id, order_date, status)
    VALUES (10, GETDATE(), 'Processing');

    -- Capture the new Order ID for the next step
    DECLARE @NewOrderID INT = SCOPE_IDENTITY();

    -- 2. Add an item to the Order (OrderDetails)
    INSERT INTO dbo.OrderDetails (order_id, product_id, quantity, unit_price)
    VALUES (@NewOrderID, 501, 2, 19.99);

    -- 3. Deduct stock from the Inventory (Products table)
    -- This will fail if our CHECK constraint (StockLevel >= 0) is violated!
    UPDATE dbo.Products
    SET reorder_level = reorder_level - 2
    WHERE product_id = 501;

    -- If we reached this point without errors, save everything!
    COMMIT TRANSACTION;
    PRINT 'Transaction committed successfully.';

END TRY
BEGIN CATCH
    -- Something went wrong! Undo everything.
    IF @@TRANCOUNT > 0
    BEGIN
        ROLLBACK TRANSACTION;
        PRINT 'Transaction rolled back due to error: ' + ERROR_MESSAGE();
    END
END CATCH;

-- ===============================================================================
-- LOGIC SUMMARY:
-- - Atomicity: Either the order, details, and stock update all happen, or none do.
-- - SCOPE_IDENTITY(): Safely retrieves the ID of the order we just created.
-- - ERROR_MESSAGE(): Provides feedback on why the checkout failed.
-- ===============================================================================
