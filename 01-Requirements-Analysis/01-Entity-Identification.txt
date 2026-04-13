/*
===============================================================================
FILE NAME:    01-Entity-Identification.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Identifying the core real-world objects the database will track.
===============================================================================
1. GOAL:       Define at least 5 key entities (e.g., Products, Suppliers, Orders).
2. TASK:       List each entity with its purpose and initial attributes.
3. LOGIC:      Translate business needs into a list of potential database tables.
===============================================================================
*/

1. ENTITY: Products
   PURPOSE: Stores master data for every unique item in the catalog.
   ATTRIBUTES: 
     - product_id (Primary Key)
     - name (e.g., 'Wireless Mouse')
     - sku (Stock Keeping Unit - unique code)
     - category (e.g., 'Electronics')
     - unit_price

2. ENTITY: Suppliers
   PURPOSE: Tracks companies providing the goods to our warehouse.
   ATTRIBUTES:
     - supplier_id (Primary Key)
     - company_name
     - contact_email
     - lead_time_days (how long delivery takes)

3. ENTITY: Inventory
   PURPOSE: Manages the actual physical stock levels and locations.
   ATTRIBUTES:
     - inventory_id (Primary Key)
     - product_id (Foreign Key to Products)
     - quantity_on_hand
     - warehouse_bin_location (e.g., 'A-10-05')

4. ENTITY: Orders
   PURPOSE: Header information for outbound sales or shipments.
   ATTRIBUTES:
     - order_id (Primary Key)
     - customer_id
     - order_date
     - status (e.g., 'Pending', 'Shipped', 'Cancelled')

5. ENTITY: Order_Items
   PURPOSE: Details each specific product and quantity within an order.
   ATTRIBUTES:
     - order_item_id (Primary Key)
     - order_id (Foreign Key to Orders)
     - product_id (Foreign Key to Products)
     - quantity_ordered
     - line_price (price at time of sale)

===============================================================================
LOGIC SUMMARY:
The system separates 'Products' (what it is) from 'Inventory' (how many we have 
and where). 'Orders' act as a parent to 'Order_Items', allowing multiple 
products to be sold in a single transaction.
===============================================================================
