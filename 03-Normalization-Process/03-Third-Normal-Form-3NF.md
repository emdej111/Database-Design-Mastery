/*
===============================================================================
FILE NAME:    03-Third-Normal-Form-3NF.md
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Removing transitive dependencies to ensure data independence.
===============================================================================
1. GOAL:       Achieve 3NF by ensuring non-key columns depend ONLY on the PK.
2. TASK:       Move attributes like 'SupplierCity' to a separate 'Suppliers' table.
3. LOGIC:      Prevents update anomalies (e.g., changing a city name in 1000 places).
===============================================================================
*/
