/*
===============================================================================
FILE NAME:    03-Concurrency-Control-Locking.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         01-05-2026
DESCRIPTION:  Managing simultaneous data access to prevent race conditions.
===============================================================================
1. GOAL:       Understand and demonstrate Isolation Levels (e.g., Read Committed).
2. TASK:       Simulate a scenario where two users try to buy the last item in stock.
3. LOGIC:      Explain how SQL Server uses 'Locks' to maintain data accuracy.
===============================================================================
*/

-- 1. Setting the Isolation Level
-- 'Read Committed' is the standard that prevents reading "dirty" (uncommitted) data.
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

BEGIN TRANSACTION;

    -- 2. The Scenario: Checking and Locking the row
    -- We use (UPDLOCK) to tell the database:
    -- "I am reading this now, but I intend to update it. Don't let anyone else touch it!"
    DECLARE @CurrentStock INT;
    DECLARE @NewOrderID INT;

    SELECT @CurrentStock = quantity_on_hand
    FROM dbo.Inventory WITH (UPDLOCK)
    WHERE product_id = 6;

    -- 3. Business Logic: Can we actually sell it?
    IF @CurrentStock >= 1
    BEGIN
        -- Simulate a small delay (thinking time)
        -- WAITFOR DELAY '00:00:05';

        -- Create the order and ship it. The trigger trg_Orders_DeductStock deducts
        -- the stock, so we do not update Inventory here a second time.
        INSERT INTO dbo.Orders (customer_id, status)
        VALUES (10, 'Pending');

        SET @NewOrderID = SCOPE_IDENTITY();

        INSERT INTO dbo.OrderDetails (order_id, product_id, quantity, unit_price)
        VALUES (@NewOrderID, 6, 1, 19.99);

        UPDATE dbo.Orders
        SET status = 'Shipped'
        WHERE order_id = @NewOrderID;

        PRINT 'Sale successful! Item reserved.';
        COMMIT TRANSACTION;
    END
    ELSE
    BEGIN
        PRINT 'Sale failed. Out of stock.';
        ROLLBACK TRANSACTION;
    END

-- ===============================================================================
-- LOGIC SUMMARY:
-- - UPDLOCK: Places a 'U' lock on the row, preventing other transactions
--   from modifying it until we are done.
-- - READ COMMITTED: Ensures that if Ema is halfway through a purchase,
--   Marko won't see her "temporary" stock values.
-- - Race Condition: Prevented because the second user must wait for the first
--   transaction to COMMIT or ROLLBACK.
-- ===============================================================================
