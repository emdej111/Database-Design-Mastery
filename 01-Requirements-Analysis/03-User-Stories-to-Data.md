# User Stories to Data

Bridging the gap between user needs and database structures.

| | |
|---|---|
| **File** | `03-User-Stories-to-Data.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 13-04-2026 |

* **Goal:** Translate user requirements into specific data points.
* **Task:** Write 3 User Stories (e.g., "As a customer, I want to see my orders").
* **Logic:** Identify which tables and columns are needed to fulfill each story.

---

## 1. User Story: Warehouse Manager Inventory Check

> "As a Warehouse Manager, I want to see which products are low on stock
> so that I can reorder them from the supplier."

**Data points needed:**

| Table | Columns |
|---|---|
| Products | `name`, `sku` |
| Inventory | `quantity_on_hand` |
| Suppliers | `company_name`, `contact_email` |

**Logic:** SELECT products where `quantity_on_hand` < threshold.

## 2. User Story: Customer Order History

> "As a Customer, I want to view my past orders and see the total
> amount I spent on each one."

**Data points needed:**

| Table | Columns |
|---|---|
| Orders | `order_id`, `order_date`, `total_amount` |
| Order_Items | `quantity_ordered`, `line_price` |
| Products | `name` |

**Logic:** JOIN Orders with Order_Items to show specific products bought.

## 3. User Story: Supplier Performance Tracking

> "As a Purchasing Agent, I want to see how long it takes for a
> specific supplier to deliver products."

**Data points needed:**

| Table | Columns |
|---|---|
| Suppliers | `company_name`, `lead_time_days` |
| Products | `name`, `supplier_id` |

**Logic:** Link Products to their Suppliers to identify source of goods.

## Logic Summary

User stories dictate our SQL JOIN strategy. By identifying that a Manager
needs both 'Inventory' and 'Suppliers' data, we know we must maintain
strong Foreign Key relationships between those tables.
