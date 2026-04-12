/*
===============================================================================
FILE NAME:    02-Transaction-Error-Handling.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Implementing TRY...CATCH logic with COMMIT and ROLLBACK.
===============================================================================
1. GOAL:       Ensure inventory stock and order records remain synchronized.
2. TABLES:     dbo.Orders, dbo.OrderDetails, dbo.Products.
3. LOGIC:      Wrap multiple DML statements in a transaction block. 
               If any step fails, ROLLBACK all changes to the last consistent state.
===============================================================================
*/
