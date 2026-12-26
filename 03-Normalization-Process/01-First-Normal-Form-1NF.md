# First Normal Form (1NF)

Ensuring atomicity of data and removing multi-valued attributes.

| | |
|---|---|
| **File** | `01-First-Normal-Form-1NF.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 14-04-2026 |

* **Goal:** Achieve 1NF by ensuring each cell contains a single value.
* **Task:** Identify and fix "repeating groups" or comma-separated lists.
* **Logic:** Data atomicity is required for efficient filtering and sorting.

---

## 1. What Is 1NF?

* **Rule 1:** Each column must contain atomic (indivisible) values.
* **Rule 2:** There are no repeating groups or comma-separated lists.
* **Rule 3:** Each row must be unique (identified by a Primary Key).

## 2. The "Un-Normalized" Problem (Example)

| Order_ID | Customer | Products (THE ERROR) |
|---|---|---|
| 101 | Ema | Mouse, Keyboard, Monitor **<-- WRONG!** |

## 3. The 1NF Solution (Atomicity)

| Order_ID | Product_ID | Customer |
|---|---|---|
| 101 | 1 (Mouse) | Ema |
| 101 | 2 (Keybd) | Ema |
| 101 | 3 (Monit) | Ema |

## 4. Business Logic for SmartInventory

* Instead of storing multiple items in one 'Order' row, we use the
  'Order_Items' table where every single item gets its own separate row.
* This allows the system to filter by a single product name without
  having to "parse" a long string of text.

## Logic Summary

Atomicity means the data is at its smallest possible part. If Ema buys
three things, we create three rows. This makes it easy for SQL to
sum up the total quantity and manage stock levels for each item.
