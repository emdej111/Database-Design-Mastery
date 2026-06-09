/*
===============================================================================
FILE NAME:    01-Clustered-vs-NonClustered-Indexes.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         19-04-2026
DESCRIPTION:  Optimizing data retrieval paths through strategic indexing.
===============================================================================
1. GOAL:       Improve query performance for frequent search filters.
2. TABLES:     dbo.Products, dbo.Customers.
3. LOGIC:       - Set Clustered Index on PK for physical ordering.
               - Create Non-Clustered Indexes on 'SKU' and 'Email' to speed up
                 lookups from the Python application layer.
===============================================================================
*/

-- 1. CLUSTERED INDEX (The Physical Order)
-- In most SQL systems, the PRIMARY KEY automatically creates a Clustered Index.
-- This physically sorts the rows on the disk by the ID.

-- 2. NON-CLUSTERED INDEX on Products
-- Why? Because your Python app will often search for a product by its barcode/SKU,
-- not just by its ID. Without this, the DB has to scan every single row.
CREATE UNIQUE NONCLUSTERED INDEX IX_Products_SKU
ON dbo.Products (sku);

-- 3. NON-CLUSTERED INDEX on Customers
-- Why? When Ema tries to login or check-out, sistem will search her by email.
-- This index makes that search near-instant.
CREATE UNIQUE NONCLUSTERED INDEX IX_Customers_Email
ON dbo.Customers (email);

-- 4. LOGIC SUMMARY:
-- - Clustered Index: Like the page numbers in a book (there can be only one).
-- - Non-Clustered Index: Like the alphabetical index at the back of a book.
-- - UNIQUE: Tells the database that it should never allow two identical SKUs or Emails.
