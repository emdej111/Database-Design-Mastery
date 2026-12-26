# Business Rules Mapping

Mapping the logical constraints and rules of the business.

| | |
|---|---|
| **File** | `02-Business-Rules-Mapping.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 13-04-2026 |

* **Goal:** Establish constraints (e.g., "Can a product exist without a category?").
* **Task:** Define 1:1, 1:N, and N:M relationship rules between entities.
* **Logic:** Ensure data integrity by anticipating how data should behave.

---

## 1. Logical Constraints

* **Product Existence:** A product MUST have a Name and a SKU. Price cannot be
  less than or equal to 0.
* **Inventory Safety:** `quantity_on_hand` cannot be negative. If it reaches 0,
  the system must flag it as 'Out of Stock'.
* **Order Integrity:** An order cannot be created without at least one
  associated Order_Item.
* **Unique SKU:** Every product SKU must be unique across the entire system.

## 2. Relationship Rules

* **Products to Suppliers (1:N):** Each product is assigned to one primary
  supplier, but one supplier can provide many products.
* **Products to Inventory (1:1):** Each unique Product ID has exactly one
  corresponding entry in the Inventory table (per warehouse location).
* **Orders to Order_Items (1:N):** One Order header can contain multiple
  items, but each item belongs to exactly one Order.
* **Products to Orders (N:M):** Many products can appear in many different
  orders. This is handled via the Order_Items bridge table.

## 3. Data Integrity Logic

* **Deletion Rule:** You cannot delete a Product if it is linked to an
  existing Order or has stock in Inventory (Restricted Delete).
* **Status Automation:** When an Order status changes to 'Shipped', the
  Inventory quantity must automatically decrease.

## Summary

These rules ensure that the database remains consistent. By defining that
products must have unique SKUs and that stock cannot be negative, we
prevent "ghost" data and inventory errors in the source code.
