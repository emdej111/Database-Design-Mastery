/*
===============================================================================
FILE NAME:    01-First-Normal-Form-1NF.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         14-04-2026
DESCRIPTION:  Ensuring atomicity of data and removing multi-valued attributes.
===============================================================================
1. GOAL:       Achieve 1NF by ensuring each cell contains a single value.
2. TASK:       Identify and fix "repeating groups" or comma-separated lists.
3. LOGIC:      Data atomicity is required for efficient filtering and sorting.
===============================================================================
*/

1. WHAT IS 1NF?
   - Rule 1: Each column must contain atomic (indivisible) values.
   - Rule 2: There are no repeating groups or comma-separated lists.
   - Rule 3: Each row must be unique (identified by a Primary Key).

2. THE "UN-NORMALIZED" PROBLEM (Example)
   Order_ID | Customer | Products (THE ERROR)
   ---------|----------|---------------------------------
   101      | Ema      | Mouse, Keyboard, Monitor  <-- WRONG!

3. THE 1NF SOLUTION (Atomicity)
   Order_ID | Product_ID | Customer
   ---------|------------|----------
   101      | 1 (Mouse)  | Ema
   101      | 2 (Keybd)  | Ema
   101      | 3 (Monit)  | Ema

4. BUSINESS LOGIC FOR SMARTINVENTORY
   - Instead of storing multiple items in one 'Order' row, we use the
     'Order_Items' table where every single item gets its own separate row.
   - This allows the system to filter by a single product name without
     having to "parse" a long string of text.

===============================================================================
LOGIC SUMMARY:
Atomicity means the data is at its smallest possible part. If Ema buys
three things, we create three rows. This makes it easy for SQL to
sum up the total quantity and manage stock levels for each item.
===============================================================================
