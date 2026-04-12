/*
===============================================================================
FILE NAME:    01-Clustered-vs-NonClustered-Indexes.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Optimizing data retrieval paths through strategic indexing.
===============================================================================
1. GOAL:       Improve query performance for frequent search filters.
2. TABLES:     dbo.Products, dbo.Customers.
3. LOGIC:       - Set Clustered Index on PK for physical ordering.
               - Create Non-Clustered Indexes on 'SKU' and 'Email' to speed up
                 lookups from the Python application layer.
===============================================================================
*/
