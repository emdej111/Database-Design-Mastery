# Second Normal Form (2NF)

Eliminating partial functional dependencies.

| | |
|---|---|
| **File** | `02-Second-Normal-Form-2NF.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 14-04-2026 |

* **Goal:** Meet 2NF requirements where all non-key columns depend on the WHOLE PK.
* **Task:** Split tables where attributes depend only on part of a composite key.
* **Logic:** Reduces redundancy in junction tables (like OrderDetails).

---

## 1. What Is 2NF?

* **Rule 1:** Must already be in 1NF (Atomic values).
* **Rule 2:** Remove Partial Dependencies.
* **Definition:** All non-key columns must depend on the WHOLE Primary Key.

## 2. The "Redundancy" Problem (Example)

In a table where (Order_ID + Product_ID) is the composite PK:

| Order_ID | Product_ID | Product_Name | Customer_Name (Ema) |
|---|---|---|---|
| 101 | 1 | Mouse | Ema |
| 101 | 2 | Keyboard | Ema |

* **ERROR:** 'Product_Name' depends ONLY on 'Product_ID', not on 'Order_ID'.
* **ERROR:** 'Customer_Name' depends ONLY on 'Order_ID', not on 'Product_ID'.

## 3. The 2NF Solution (Splitting Tables)

By splitting the data, we stop repeating Ema's name and Product names:

| Table | Columns |
|---|---|
| Orders | Order_ID, Customer_ID, Order_Date |
| Products | Product_ID, Product_Name, Price |
| Order_Items | Order_ID, Product_ID, Quantity |

## 4. Business Logic for SmartInventory

* If Ema changes her name or a Product changes its name, we only have
  to update it in ONE place (the master table), not in every
  single order row.

## Logic Summary

2NF is about "Full Functional Dependency". A piece of info should only
live in a table where it belongs to the Primary Key. This saves
storage space and prevents data inconsistency.
