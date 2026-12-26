/*
===============================================================================
FILE NAME:    02-Demo-Queries.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         26-12-2026
DESCRIPTION:  Five queries that show how the SmartInventory schema works.
===============================================================================
1. GOAL:       Answer real business questions with the sample data.
2. TABLES:     All 7 tables.
3. LOGIC:      - Calculate order totals from the order lines.
               - Compare the stock with the reorder level.
               - Test the stock trigger and cancel the test with ROLLBACK.
===============================================================================
*/

USE SmartInventory;
GO

SET NOCOUNT ON;

-- STEP 1: Revenue per customer
-- LEFT JOIN keeps customers without orders. The status filter is in ON, because
-- in WHERE it would remove those customers again.
SELECT c.customer_id AS CustomerID,
       c.first_name + ' ' + c.last_name AS CustomerName,
       COUNT(DISTINCT o.order_id) AS Orders, -- DISTINCT, because an order has one row per line here
       COALESCE(SUM(od.quantity * od.unit_price), 0) AS Revenue
FROM dbo.Customers c
LEFT JOIN dbo.Orders o
    ON c.customer_id = o.customer_id
    AND o.status IN ('Shipped', 'Delivered') -- pending and cancelled orders are not revenue
LEFT JOIN dbo.OrderDetails od
    ON o.order_id = od.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY Revenue DESC, CustomerID;

-- STEP 2: Products that are low on stock, with the supplier to contact
SELECT p.sku AS Sku,
       p.product_name AS ProductName,
       inv.quantity_on_hand AS QuantityOnHand,
       p.reorder_level AS ReorderLevel,
       CASE WHEN inv.quantity_on_hand = 0 THEN 'Out of Stock' ELSE 'Low' END AS StockStatus,
       s.company_name AS Supplier,
       s.contact_email AS ContactEmail,
       s.lead_time_days AS LeadTimeDays
FROM dbo.Products p
JOIN dbo.Inventory inv
    ON p.product_id = inv.product_id
JOIN dbo.Suppliers s
    ON p.supplier_id = s.supplier_id
WHERE p.is_active = 1
  AND inv.quantity_on_hand <= p.reorder_level
ORDER BY inv.quantity_on_hand, p.sku;

-- STEP 3: Orders and revenue per month
SELECT DATEFROMPARTS(YEAR(o.order_date), MONTH(o.order_date), 1) AS OrderMonth,
       COUNT(DISTINCT o.order_id) AS Orders,
       SUM(od.quantity * od.unit_price) AS Revenue
FROM dbo.Orders o
JOIN dbo.OrderDetails od
    ON o.order_id = od.order_id
WHERE o.status IN ('Shipped', 'Delivered')
GROUP BY DATEFROMPARTS(YEAR(o.order_date), MONTH(o.order_date), 1)
ORDER BY OrderMonth;

-- STEP 4: Best-selling product in every category
WITH ProductSales AS (
    SELECT p.category_id,
           p.product_name,
           SUM(od.quantity * od.unit_price) AS Revenue,
           RANK() OVER (PARTITION BY p.category_id
                        ORDER BY SUM(od.quantity * od.unit_price) DESC) AS SalesRank
    FROM dbo.OrderDetails od
    JOIN dbo.Orders o
        ON od.order_id = o.order_id
    JOIN dbo.Products p
        ON od.product_id = p.product_id
    WHERE o.status IN ('Shipped', 'Delivered')
    GROUP BY p.category_id, p.product_name
)
SELECT cat.category_name AS Category,
       ps.product_name AS ProductName,
       ps.Revenue
FROM ProductSales ps
JOIN dbo.Categories cat
    ON ps.category_id = cat.category_id
WHERE ps.SalesRank = 1
ORDER BY ps.Revenue DESC;

-- STEP 5: The trigger deducts the stock when an order is shipped
-- The test runs in a transaction and ends with ROLLBACK, so the sample data stays the same
DECLARE @OrderID INT;
DECLARE @StockBefore TABLE (
    product_id INT PRIMARY KEY,
    quantity_on_hand INT NOT NULL
);

-- The oldest pending order that can be shipped completely
SELECT @OrderID = MIN(o.order_id)
FROM dbo.Orders o
WHERE o.status = 'Pending'
  AND NOT EXISTS (
      SELECT 1
      FROM dbo.OrderDetails od
      JOIN dbo.Inventory inv
          ON od.product_id = inv.product_id
      WHERE od.order_id = o.order_id
        AND od.quantity > inv.quantity_on_hand
  );

BEGIN TRANSACTION;
    INSERT INTO @StockBefore (product_id, quantity_on_hand)
    SELECT inv.product_id,
           inv.quantity_on_hand
    FROM dbo.Inventory inv;

    UPDATE dbo.Orders
    SET status = 'Shipped'
    WHERE order_id = @OrderID;

    SELECT od.order_id AS OrderID,
           p.product_name AS ProductName,
           sb.quantity_on_hand AS StockBefore,
           od.quantity AS Ordered,
           inv.quantity_on_hand AS StockAfter
    FROM dbo.OrderDetails od
    JOIN dbo.Products p
        ON od.product_id = p.product_id
    JOIN @StockBefore sb
        ON od.product_id = sb.product_id
    JOIN dbo.Inventory inv
        ON od.product_id = inv.product_id
    WHERE od.order_id = @OrderID
    ORDER BY p.product_name;
ROLLBACK TRANSACTION;
GO

/* LOGIC EXPLANATION:
   1. ORDER TOTAL: No query reads a saved total. It is always SUM(quantity * unit_price),
      with the price at time of sale.
   2. LOW STOCK: This needs both the stock (Inventory) and the threshold (Products).
   3. TRIGGER: The UPDATE changes only Orders, but the Inventory rows change too. */
