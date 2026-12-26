/*
===============================================================================
FILE NAME:    03-User-Stories-to-Data.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Bridging the gap between user needs and database structures.
===============================================================================
1. GOAL:       Translate user requirements into specific data points.
2. TASK:       Write 3 User Stories (e.g., "As a customer, I want to see my orders").
3. LOGIC:      Identify which tables and columns are needed to fulfill each story.
===============================================================================
*/

1. USER STORY: Warehouse Manager Inventory Check
   "As a Warehouse Manager, I want to see which products are low on stock
   so that I can reorder them from the supplier."

   DATA POINTS NEEDED:
   - Table: Products (Column: name, sku)
   - Table: Inventory (Column: quantity_on_hand)
   - Table: Suppliers (Column: company_name, contact_email)
   - Logic: SELECT products where quantity_on_hand < threshold.

2. USER STORY: Customer Order History
   "As a Customer, I want to view my past orders and see the total
   amount I spent on each one."

   DATA POINTS NEEDED:
   - Table: Orders (Column: order_id, order_date, total_amount)
   - Table: Order_Items (Column: quantity_ordered, line_price)
   - Table: Products (Column: name)
   - Logic: JOIN Orders with Order_Items to show specific products bought.

3. USER STORY: Supplier Performance Tracking
   "As a Purchasing Agent, I want to see how long it takes for a
   specific supplier to deliver products."

   DATA POINTS NEEDED:
   - Table: Suppliers (Column: company_name, lead_time_days)
   - Table: Products (Column: name, supplier_id)
   - Logic: Link Products to their Suppliers to identify source of goods.

===============================================================================
LOGIC SUMMARY:
User stories dictate our SQL JOIN strategy. By identifying that a Manager
needs both 'Inventory' and 'Suppliers' data, we know we must maintain
strong Foreign Key relationships between those tables.
===============================================================================
