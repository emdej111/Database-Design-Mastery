/*
===============================================================================
FILE NAME:    02-Second-Normal-Form-2NF.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         14-04-2026
DESCRIPTION:  Eliminating partial functional dependencies.
===============================================================================
1. GOAL:       Meet 2NF requirements where all non-key columns depend on the WHOLE PK.
2. TASK:       Split tables where attributes depend only on part of a composite key.
3. LOGIC:      Reduces redundancy in junction tables (like OrderDetails).
===============================================================================
*/

1. WHAT IS 2NF?
   - Rule 1: Must already be in 1NF (Atomic values).
   - Rule 2: Remove Partial Dependencies.
   - Definition: All non-key columns must depend on the WHOLE Primary Key.

2. THE "REDUNDANCY" PROBLEM (Example)
   In a table where (Order_ID + Product_ID) is the composite PK:

   Order_ID | Product_ID | Product_Name | Customer_Name (Ema)
   ---------|------------|--------------|---------------
   101      | 1          | Mouse        | Ema
   101      | 2          | Keyboard     | Ema

   ERROR: 'Product_Name' depends ONLY on 'Product_ID', not on 'Order_ID'.
   ERROR: 'Customer_Name' depends ONLY on 'Order_ID', not on 'Product_ID'.

3. THE 2NF SOLUTION (Splitting Tables)
   By splitting the data, we stop repeating Ema's name and Product names:

   TABLE: Orders (Order_ID, Customer_ID, Order_Date)
   TABLE: Products (Product_ID, Product_Name, Price)
   TABLE: Order_Items (Order_ID, Product_ID, Quantity)

4. BUSINESS LOGIC FOR SMARTINVENTORY
   - If Ema changes her name or a Product changes its name, we only have
     to update it in ONE place (the master table), not in every
     single order row.

===============================================================================
LOGIC SUMMARY:
2NF is about "Full Functional Dependency". A piece of info should only
live in a table where it belongs to the Primary Key. This saves
storage space and prevents data inconsistency.
===============================================================================
