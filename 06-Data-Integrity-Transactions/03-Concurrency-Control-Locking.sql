/*
===============================================================================
FILE NAME:    03-Concurrency-Control-Locking.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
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

    SELECT @CurrentStock = reorder_level
    FROM dbo.Products WITH (UPDLOCK)
    WHERE product_id = 501;

    -- 3. Business Logic: Can we actually sell it?
    IF @CurrentStock >= 1
    BEGIN
        -- Simulate a small delay (thinking time)
        -- WAITFOR DELAY '00:00:05';

        UPDATE dbo.Products
        SET reorder_level = reorder_level - 1
        WHERE product_id = 501;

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
