# Entity Identification

Identifying the core real-world objects the database will track.

| | |
|---|---|
| **File** | `01-Entity-Identification.md` |
| **Project** | SmartInventory System |
| **Author** | emdej111 - Monika Jurak |
| **Date** | 13-04-2026 |

* **Goal:** Define at least 5 key entities (e.g., Products, Suppliers, Orders).
* **Task:** List each entity with its purpose and initial attributes.
* **Logic:** Translate business needs into a list of potential database tables.

---

## 1. Entity: Products

**Purpose:** Stores master data for every unique item in the catalog.

**Attributes:**
* `product_id` (Primary Key)
* `name` (e.g., 'Wireless Mouse')
* `sku` (Stock Keeping Unit - unique code)
* `category` (e.g., 'Electronics')
* `unit_price`

## 2. Entity: Suppliers

**Purpose:** Tracks companies providing the goods to our warehouse.

**Attributes:**
* `supplier_id` (Primary Key)
* `company_name`
* `contact_email`
* `lead_time_days` (how long delivery takes)

## 3. Entity: Inventory

**Purpose:** Manages the actual physical stock levels and locations.

**Attributes:**
* `inventory_id` (Primary Key)
* `product_id` (Foreign Key to Products)
* `quantity_on_hand`
* `warehouse_bin_location` (e.g., 'A-10-05')

## 4. Entity: Orders

**Purpose:** Header information for outbound sales or shipments.

**Attributes:**
* `order_id` (Primary Key)
* `customer_id`
* `order_date`
* `status` (e.g., 'Pending', 'Shipped', 'Cancelled')

## 5. Entity: Order_Items

**Purpose:** Details each specific product and quantity within an order.

**Attributes:**
* `order_item_id` (Primary Key)
* `order_id` (Foreign Key to Orders)
* `product_id` (Foreign Key to Products)
* `quantity_ordered`
* `line_price` (price at time of sale)

## Logic Summary

The system separates 'Products' (what it is) from 'Inventory' (how many we have
and where). 'Orders' act as a parent to 'Order_Items', allowing multiple
products to be sold in a single transaction.
