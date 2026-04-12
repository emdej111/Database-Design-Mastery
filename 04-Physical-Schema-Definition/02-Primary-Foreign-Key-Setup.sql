/*
===============================================================================
FILE NAME:    02-Primary-Foreign-Key-Setup.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Enforcing relational integrity through PK and FK constraints.
===============================================================================
1. GOAL:       Establish reliable links between Orders, Customers, and Products.
2. TABLES:     dbo.Orders, dbo.Customers, dbo.OrderDetails.
3. LOGIC:      - Define Primary Keys for unique row identification.
               - Implement Foreign Keys with 'ON DELETE NO ACTION' to prevent
                 accidental data loss of historical orders.
===============================================================================
*/
