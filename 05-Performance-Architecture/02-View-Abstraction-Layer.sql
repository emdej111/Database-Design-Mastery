/*
===============================================================================
FILE NAME:    02-View-Abstraction-Layer.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Creating a simplified data interface for application developers.
===============================================================================
1. GOAL:       Abstract complex multi-table JOINs into simple virtual tables.
2. TABLES:     dbo.Orders, dbo.OrderDetails, dbo.Products, dbo.Customers.
3. LOGIC:       Provide a clean 'vOrderSummary' view so Python only needs to 
               run 'SELECT *' instead of managing complex relational logic.
===============================================================================
*/
