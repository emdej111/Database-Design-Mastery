# ACID Properties Implementation

Theoretical framework for reliable database transactions.

| | |
|---|---|
| **File** | `01-ACID-Properties-Implementation.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 01-05-2026 |

* **Goal:** Define how the system ensures Atomicity, Consistency, Isolation, and Durability.
* **Task:** Apply ACID principles to the 'Checkout' process.
* **Logic:** Document why a transaction must be "all or nothing" to maintain integrity.

---

## 1. What Is ACID?

ACID is a set of properties that guarantee database transactions are
processed reliably.

## 2. Applying ACID to the 'Checkout' Process

Imagine Ema is buying a Laptop that is shipped immediately. The system must do two things:

* Create an Order record.
* Decrease Product Stock by 1 (the trigger `trg_Orders_DeductStock` does this
  when the order status changes to 'Shipped').

### A - Atomicity ("All or Nothing")

If the system creates the Order but fails to decrease the stock
(e.g., power outage), the whole thing is CANCELLED. We don't want
a shipped order that didn't actually take the item out of stock.

### C - Consistency (Valid State)

The transaction must follow all rules (Constraints). If decreasing
stock would result in -1 (which our CHECK constraint forbids),
the transaction must fail and keep the database in a valid state.

### I - Isolation (No Interference)

If two customers buy the last laptop at the exact same millisecond,
the DB ensures one transaction finishes before the other starts.
They won't "clash" and sell 1 item to 2 people.

### D - Durability (Permanent Change)

Once the system says "Order Successful", that data is written to
the disk. Even if the server crashes a second later, the record
is safe and won't vanish.

## 3. Logic Summary

Transactions are wrapped in `BEGIN TRANSACTION` and `COMMIT`.
If anything goes wrong, we `ROLLBACK`. This ensures 100% data integrity.

## 4. Example

`02-Transaction-Error-Handling.sql` explains the same pattern step by step.

```sql
BEGIN TRY
    BEGIN TRANSACTION; -- Start of the Atomic unit

    -- Operation 1: Create Order
    INSERT INTO dbo.Orders (customer_id, status) VALUES (10, 'Pending');
    DECLARE @NewOrderID INT = SCOPE_IDENTITY();

    INSERT INTO dbo.OrderDetails (order_id, product_id, quantity, unit_price)
    VALUES (@NewOrderID, 1, 1, 549.00);

    -- Operation 2: Update Inventory (the trigger deducts the stock)
    UPDATE dbo.Orders SET status = 'Shipped' WHERE order_id = @NewOrderID;

    COMMIT TRANSACTION; -- Makes changes permanent (Durability)
END TRY
BEGIN CATCH
    -- The Guard:
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION; -- Undoes everything (Atomicity)
    THROW;
END CATCH;
```
