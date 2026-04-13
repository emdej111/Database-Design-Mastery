/*
===============================================================================
FILE NAME:    02-Business-Rules-Mapping.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Mapping the logical constraints and rules of the business.
===============================================================================
1. GOAL:       Establish constraints (e.g., "Can a product exist without a category?").
2. TASK:       Define 1:1, 1:N, and N:M relationship rules between entities.
3. LOGIC:      Ensure data integrity by anticipating how data should behave.
===============================================================================
*/

1. LOGICAL CONSTRAINTS
   - Product Existence: A product MUST have a Name and a SKU. Price cannot be
     less than or equal to 0.
   - Inventory Safety: quantity_on_hand cannot be negative. If it reaches 0,
     the system must flag it as 'Out of Stock'.
   - Order Integrity: An order cannot be created without at least one
     associated Order_Item.
   - Unique SKU: Every product SKU must be unique across the entire system.

2. RELATIONSHIP RULES
   - Products to Suppliers (1:N): Each product is assigned to one primary
     supplier, but one supplier can provide many products.
   - Products to Inventory (1:1): Each unique Product ID has exactly one
     corresponding entry in the Inventory table (per warehouse location).
   - Orders to Order_Items (1:N): One Order header can contain multiple
     items, but each item belongs to exactly one Order.
   - Products to Orders (N:M): Many products can appear in many different
     orders. This is handled via the Order_Items bridge table.

3. DATA INTEGRITY LOGIC
   - Deletion Rule: You cannot delete a Product if it is linked to an
     existing Order or has stock in Inventory (Restricted Delete).
   - Status Automation: When an Order status changes to 'Shipped', the
     Inventory quantity must automatically decrease.

===============================================================================
SUMMARY:
These rules ensure that the database remains consistent. By defining that
products must have unique SKUs and that stock cannot be negative, we
prevent "ghost" data and inventory errors in the source code.
===============================================================================
