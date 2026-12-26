# Relationship Definitions

Defining cardinality and relationship types between tables.

| | |
|---|---|
| **File** | `02-Relationship-Definitions.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 14-04-2026 |

* **Goal:** Specify 1:1, 1:N, and N:M relationships.
* **Task:** Explain why 'Customer to Orders' is 1:N and 'Order to Product' is N:M.
* **Logic:** Justify the business logic that dictates how data is linked.

---

## 1. Relationship Types & Cardinality

### A. Suppliers to Products (1:N)
* **Type:** One-to-Many
* **Logic:** One supplier can provide a whole catalog of different products,
  but to keep logistics simple, each product has one primary supplier.

### B. Products to Inventory (1:1)
* **Type:** One-to-One
* **Logic:** For each unique Product ID, there is exactly one record in the
  Inventory table tracking its specific stock level in the warehouse.

### C. Customers to Orders (1:N)
* **Type:** One-to-Many
* **Logic:** A single customer can place many orders over time, but each
  specific order belongs to only one customer.

### D. Orders to Products (N:M)
* **Type:** Many-to-Many
* **Logic:** An order can contain many different products, and a single
  product can be part of many different orders.

## 2. Logical Justification

**Why 1:N (Customer to Orders)?**
If it were 1:1, a customer could only ever buy one thing in their life.
By using 1:N, we allow the business to have loyal, repeat customers.

**Why N:M (Orders to Products)?**
This is the "Amazon" model. If a customer couldn't put more than one
item in a basket, or if a specific book could only be sold to one
person ever, the system would be useless for retail.

## 3. Architectural Consequence

* 1:N relationships are handled by placing a Foreign Key in the "Many" side.
* N:M relationships REQUIRE a junction table (Order_Items) to function.
