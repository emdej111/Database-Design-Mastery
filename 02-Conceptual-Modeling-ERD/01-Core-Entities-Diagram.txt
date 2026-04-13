/*
===============================================================================
FILE NAME:    01-Core-Entities-Diagram.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Technical documentation for the high-level ER Diagram (PNG).
===============================================================================
1. GOAL:       Visualize all core entities and their primary associations.
2. TASK:       Review the 01-Core-Entities-Diagram.png for table structures.
3. LOGIC:      Ensure every entity is represented with its PK and relevant FKs.
===============================================================================
*/

1. CORE ENTITIES & KEY STRUCTURE
   -------------------------------------------------------------------------
   ENTITY: Products
   - PK: product_id (Integer, Unique)
   - Attributes: name, sku, unit_price
   - FK: supplier_id (References Suppliers.supplier_id)

   ENTITY: Suppliers
   - PK: supplier_id (Integer, Unique)
   - Attributes: company_name, contact_email, lead_time_days

   ENTITY: Inventory
   - PK: inventory_id (Integer, Unique)
   - FK: product_id (References Products.product_id)
   - Attributes: quantity_on_hand, warehouse_bin_location

   ENTITY: Orders
   - PK: order_id (Integer, Unique)
   - Attributes: order_date, total_amount, status

   ENTITY: Order_Items (Junction Entity)
   - PK: order_item_id (Integer, Unique)
   - FK: order_id (References Orders.order_id)
   - FK: product_id (References Products.product_id)
   - Attributes: quantity_ordered, line_price

2. DIAGRAM LOGIC (Visual Associations)
   - [Suppliers] --(1:N)--> [Products]
   - [Products]  --(1:1)--> [Inventory]
   - [Orders]    --(1:N)--> [Order_Items]
   - [Products]  --(1:N)--> [Order_Items]

===============================================================================
TECHNICAL SUMMARY:
This diagram structure ensures that we can trace any product back to its
supplier and any order item back to its parent order. The junction table
(Order_Items) resolves the Many-to-Many relationship between Orders and Products.
===============================================================================
