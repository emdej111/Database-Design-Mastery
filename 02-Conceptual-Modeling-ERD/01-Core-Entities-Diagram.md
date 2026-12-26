# Core Entities Diagram

Technical documentation for the high-level ER Diagram.

| | |
|---|---|
| **File** | `01-Core-Entities-Diagram.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 13-04-2026 |

* **Goal:** Visualize all core entities and their primary associations.
* **Task:** Review the [diagram in the README](../README.md#entity-relationship-diagram) for the final table structures.
* **Logic:** Ensure every entity is represented with its PK and relevant FKs.

---

## 1. Core Entities & Key Structure

### Products
* **PK:** `product_id` (Integer, Unique)
* **Attributes:** `name`, `sku`, `unit_price`
* **FK:** `supplier_id` (References `Suppliers.supplier_id`)

### Suppliers
* **PK:** `supplier_id` (Integer, Unique)
* **Attributes:** `company_name`, `contact_email`, `lead_time_days`

### Inventory
* **PK:** `inventory_id` (Integer, Unique)
* **FK:** `product_id` (References `Products.product_id`)
* **Attributes:** `quantity_on_hand`, `warehouse_bin_location`

### Orders
* **PK:** `order_id` (Integer, Unique)
* **Attributes:** `order_date`, `total_amount`, `status`

### Order_Items (Junction Entity)
* **PK:** `order_item_id` (Integer, Unique)
* **FK:** `order_id` (References `Orders.order_id`)
* **FK:** `product_id` (References `Products.product_id`)
* **Attributes:** `quantity_ordered`, `line_price`

## 2. Diagram Logic (Visual Associations)

| From | Cardinality | To |
|---|---|---|
| Suppliers | 1:N | Products |
| Products | 1:1 | Inventory |
| Orders | 1:N | Order_Items |
| Products | 1:N | Order_Items |

## Technical Summary

This diagram structure ensures that we can trace any product back to its
supplier and any order item back to its parent order. The junction table
(Order_Items) resolves the Many-to-Many relationship between Orders and Products.
