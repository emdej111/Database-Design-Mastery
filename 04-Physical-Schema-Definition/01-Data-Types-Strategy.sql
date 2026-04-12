/*
===============================================================================
FILE NAME:    01-Data-Types-Strategy.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Defining the physical storage layer using optimized data types.
===============================================================================
1. GOAL:       Create 'Products' and 'Categories' tables with precise types.
2. TABLES:     dbo.Products, dbo.Categories.
3. LOGIC:      - Use NVARCHAR(100) for names to support special characters.
               - Use DECIMAL(10,2) for prices to avoid floating-point errors.
               - Choose INT vs SMALLINT based on cardinality expectations.
===============================================================================
*/
