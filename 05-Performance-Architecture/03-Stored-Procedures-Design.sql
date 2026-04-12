/*
===============================================================================
FILE NAME:    03-Stored-Procedures-Design.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Encapsulating business logic within the database engine.
===============================================================================
1. GOAL:       Create reusable routines for common tasks like inventory updates.
2. TABLES:     dbo.Inventory, dbo.Products.
3. LOGIC:       - Develop 'sp_UpdateStock' to handle atomic increment/decrement.
               - Use input parameters to keep the application code lean.
===============================================================================
*/
