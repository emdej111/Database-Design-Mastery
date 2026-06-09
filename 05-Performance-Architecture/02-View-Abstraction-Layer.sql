/*
===============================================================================
FILE NAME:    02-View-Abstraction-Layer.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         23-04-2026
DESCRIPTION:  Creating a simplified data interface for application developers.
===============================================================================
1. GOAL:       Abstract complex multi-table JOINs into simple virtual tables.
2. TABLES:     dbo.Orders, dbo.OrderDetails, dbo.Products, dbo.Customers.
3. LOGIC:       Provide a clean 'vOrderSummary' view so Python only needs to 
               run 'SELECT *' instead of managing complex relational logic.
===============================================================================
*/

-- 1. Create a View for Order Summaries
-- This abstracts 4 different tables into one virtual table
CREATE VIEW dbo.vOrderSummary AS
SELECT
    o.order_id,
    o.order_date,
    c.first_name + ' ' + c.last_name AS customer_full_name,
    p.product_name,
    od.quantity,
    od.unit_price,
    (od.quantity * od.unit_price) AS line_total, -- Calculated field
    o.status
FROM dbo.Orders o
JOIN dbo.Customers c ON o.customer_id = c.customer_id
JOIN dbo.OrderDetails od ON o.order_id = od.order_id
JOIN dbo.Products p ON od.product_id = p.product_id;

-- 2. LOGIC SUMMARY:
-- - Abstraction: Python developers don't need to know the JOIN logic.
-- - Security: We can give access to the View without showing the whole Customers table.
-- - Efficiency: Calculations like 'line_total' are done once in the DB.
