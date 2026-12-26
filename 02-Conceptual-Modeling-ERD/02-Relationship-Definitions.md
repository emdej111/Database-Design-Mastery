/*
===============================================================================
FILE NAME:    02-Relationship-Definitions.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         14-04-2026
DESCRIPTION:  Defining cardinality and relationship types between tables.
===============================================================================
1. GOAL:       Specify 1:1, 1:N, and N:M relationships.
2. TASK:       Explain why 'Customer to Orders' is 1:N and 'Order to Product' is N:M.
3. LOGIC:      Justify the business logic that dictates how data is linked.
===============================================================================
*/

1. RELATIONSHIP TYPES & CARDINALITY
   -------------------------------------------------------------------------
   A. Suppliers to Products (1:N)
      - Type: One-to-Many
      - Logic: One supplier can provide a whole catalog of different products,
        but to keep logistics simple, each product has one primary supplier.

   B. Products to Inventory (1:1)
      - Type: One-to-One
      - Logic: For each unique Product ID, there is exactly one record in the
        Inventory table tracking its specific stock level in the warehouse.

   C. Customers to Orders (1:N)
      - Type: One-to-Many
      - Logic: A single customer can place many orders over time, but each
        specific order belongs to only one customer.

   D. Orders to Products (N:M)
      - Type: Many-to-Many
      - Logic: An order can contain many different products, and a single
        product can be part of many different orders.

2. LOGICAL JUSTIFICATION
   -------------------------------------------------------------------------
   - Why 1:N (Customer to Orders)?
     If it were 1:1, a customer could only ever buy one thing in their life.
     By using 1:N, we allow the business to have loyal, repeat customers.

   - Why N:M (Orders to Products)?
     This is the "Amazon" model. If a customer couldn't put more than one
     item in a basket, or if a specific book could only be sold to one
     person ever, the system would be useless for retail.

3. ARCHITECTURAL CONSEQUENCE
   - 1:N relationships are handled by placing a Foreign Key in the "Many" side.
   - N:M relationships REQUIRE a junction table (Order_Items) to function.
===============================================================================
