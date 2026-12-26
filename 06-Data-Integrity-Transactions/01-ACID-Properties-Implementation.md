/*
===============================================================================
FILE NAME:    01-ACID-Properties-Implementation.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         01-05-2026
DESCRIPTION:  Theoretical framework for reliable database transactions.
===============================================================================
1. GOAL:       Define how the system ensures Atomicity, Consistency, Isolation, and Durability.
2. TASK:       Apply ACID principles to the 'Checkout' process.
3. LOGIC:      Document why a transaction must be "all or nothing" to maintain integrity.
===============================================================================
*/

1. WHAT IS ACID?
   ACID is a set of properties that guarantee database transactions are
   processed reliably.

2. APPLYING ACID TO THE 'CHECKOUT' PROCESS
   Imagine Ema is buying a Laptop. The system must do two things:
   - Create an Order record.
   - Decrease Product Stock by 1.

   A - ATOMICITY ("All or Nothing")
       If the system creates the Order but fails to decrease the stock
       (e.g., power outage), the whole thing is CANCELLED. We don't want
       an order that doesn't actually reserve the item.

   C - CONSISTENCY (Valid State)
       The transaction must follow all rules (Constraints). If decreasing
       stock would result in -1 (which our CHECK constraint forbids),
       the transaction must fail and keep the database in a valid state.

   I - ISOLATION (No Interference)
       If two customers buy the last laptop at the exact same millisecond,
       the DB ensures one transaction finishes before the other starts.
       They won't "clash" and sell 1 item to 2 people.

   D - DURABILITY (Permanent Change)
       Once the system says "Order Successful", that data is written to
       the disk. Even if the server crashes a second later, the record
       is safe and won't vanish.

3. LOGIC SUMMARY
   Transactions are wrapped in 'BEGIN TRANSACTION' and 'COMMIT'.
   If anything goes wrong, we 'ROLLBACK'. This ensures 100% data integrity.
===============================================================================



BEGIN TRANSACTION; -- Start of the Atomic unit

    -- Operation 1: Create Order
    INSERT INTO dbo.Orders (customer_id, status) VALUES (10, 'Pending');

    -- Operation 2: Update Inventory
    UPDATE dbo.Products SET reorder_level = reorder_level - 1 WHERE product_id = 501;

    -- The Guard:
    IF (Everything_OK) 
        COMMIT;   -- Makes changes permanent (Durability)
    ELSE 
        ROLLBACK; -- Undoes everything (Atomicity)
