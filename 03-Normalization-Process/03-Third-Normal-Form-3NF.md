/*
===============================================================================
FILE NAME:    03-Third-Normal-Form-3NF.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         14-04-2026
DESCRIPTION:  Removing transitive dependencies to ensure data independence.
===============================================================================
1. GOAL:       Achieve 3NF by ensuring non-key columns depend ONLY on the PK.
2. TASK:       Move attributes like 'SupplierCity' to a separate 'Suppliers' table.
3. LOGIC:      Prevents update anomalies (e.g., changing a city name in 1000 places).
===============================================================================
*/

1. WHAT IS 3NF?
   - Rule 1: Must already be in 2NF.
   - Rule 2: Remove Transitive Dependencies.
   - Definition: Non-key attributes must NOT depend on other non-key attributes.
     (Everything must depend on the Key, the Whole Key, and Nothing but the Key).

2. THE "TRANSITIVE" PROBLEM (Example)
   In the 'Products' table:

   Product_ID | Name  | Supplier_ID | Supplier_City (THE ERROR)
   -----------|-------|-------------|---------------
   501        | Mouse | 10          | Zagreb

   ERROR: 'Supplier_City' depends on 'Supplier_ID', not directly on 'Product_ID'.
   If the supplier moves to Split, we have to change it for every product!

3. THE 3NF SOLUTION (Independence)
   Move the supplier's info to its own home:

   TABLE: Products (Product_ID, Name, Supplier_ID)
   TABLE: Suppliers (Supplier_ID, Supplier_Name, Supplier_City)

4. BUSINESS LOGIC FOR SMARTINVENTORY
   - By removing 'Supplier_City' from the 'Products' table, we ensure that
     supplier data is independent.
   - This prevents "Update Anomalies" — we change the city in ONE row in
     the Suppliers table, and it's fixed everywhere.

===============================================================================
LOGIC SUMMARY:
3NF ensures that if a piece of information doesn't describe the Primary Key
directly, it doesn't belong in that table. This makes the database
flexible, clean, and extremely easy to maintain.
===============================================================================
