/*
===============================================================================
FILE NAME:    01-Sample-Data.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         26-12-2026
DESCRIPTION:  Filling the SmartInventory database with invented sample data.
===============================================================================
1. GOAL:       Provide enough rows to see how the schema works.
2. TABLES:     All 7 tables: 6 categories, 6 suppliers, 20 customers, 30 products,
               30 inventory rows, 50 orders and their order lines.
3. LOGIC:      - Insert the parent tables before the child tables.
               - Insert every order as 'Pending' and ship it afterwards, so the
                 stock is deducted by the trigger and not by hand.
WARNING:       The script first deletes all rows from the 7 tables.
===============================================================================
*/

USE SmartInventory;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON; -- any error cancels the whole script, so the data is never half loaded

BEGIN TRANSACTION;

-- STEP 1: Delete the old rows, child tables first, so the script can be repeated
DELETE FROM dbo.OrderDetails;
DELETE FROM dbo.Orders;
DELETE FROM dbo.Inventory;
DELETE FROM dbo.Products;
DELETE FROM dbo.Customers;
DELETE FROM dbo.Suppliers;
DELETE FROM dbo.Categories;

-- STEP 2: Insert the tables without a FOREIGN KEY
-- IDENTITY_INSERT allows fixed IDs, so the rows below can safely reference each other
SET IDENTITY_INSERT dbo.Categories ON;
INSERT INTO dbo.Categories (category_id, category_name, description)
VALUES
    (1, N'Computers', N'Laptops, desktops and tablets'),
    (2, N'Peripherals', N'Keyboards, mice, headsets and webcams'),
    (3, N'Monitors', N'Screens and monitor accessories'),
    (4, N'Networking', N'Routers, switches and cables'),
    (5, N'Storage', N'Internal and external drives'),
    (6, N'Office Supplies', N'Paper, chairs and small office equipment');
SET IDENTITY_INSERT dbo.Categories OFF;

-- The .example domain is reserved, so no real mailbox is used
SET IDENTITY_INSERT dbo.Suppliers ON;
INSERT INTO dbo.Suppliers (supplier_id, company_name, contact_email, lead_time_days)
VALUES
    (1, N'Adria Tech d.o.o.', N'orders@adriatech.example', 5),
    (2, N'Nordic Components AB', N'sales@nordiccomp.example', 12),
    (3, N'Pannonia Office d.o.o.', N'prodaja@pannoniaoffice.example', 3),
    (4, N'Shenzhen Bright Ltd.', N'export@szbright.example', 28),
    (5, N'Rhein Netzwerk GmbH', N'vertrieb@rheinnetz.example', 8),
    (6, N'Velebit Distribucija d.o.o.', N'nabava@velebitdist.example', 4);
SET IDENTITY_INSERT dbo.Suppliers OFF;

SET IDENTITY_INSERT dbo.Customers ON;
INSERT INTO dbo.Customers (customer_id, first_name, last_name, email)
VALUES
    (1, N'Ema', N'Horvat', N'ema.horvat@mail.example'),
    (2, N'Marko', N'Kovačević', N'marko.kovacevic@mail.example'),
    (3, N'Đurđica', N'Babić', N'durdica.babic@mail.example'),
    (4, N'Ivan', N'Marić', N'ivan.maric@mail.example'),
    (5, N'Petra', N'Jurić', N'petra.juric@mail.example'),
    (6, N'Luka', N'Novak', N'luka.novak@mail.example'),
    (7, N'Ana', N'Knežević', N'ana.knezevic@mail.example'),
    (8, N'Tomislav', N'Vuković', N'tomislav.vukovic@mail.example'),
    (9, N'Maja', N'Šimić', N'maja.simic@mail.example'),
    (10, N'Filip', N'Božić', N'filip.bozic@mail.example'),
    (11, N'Lucija', N'Pavlović', N'lucija.pavlovic@mail.example'),
    (12, N'Karlo', N'Blažević', N'karlo.blazevic@mail.example'),
    (13, N'Nika', N'Grgić', N'nika.grgic@mail.example'),
    (14, N'Josip', N'Radić', N'josip.radic@mail.example'),
    (15, N'Sara', N'Perić', N'sara.peric@mail.example'),
    (16, N'Matej', N'Filipović', N'matej.filipovic@mail.example'),
    (17, N'Dora', N'Žagar', N'dora.zagar@mail.example'),
    (18, N'Hrvoje', N'Matić', N'hrvoje.matic@mail.example'),
    (19, N'Tena', N'Lončar', N'tena.loncar@mail.example'),
    (20, N'Borna', N'Čolić', N'borna.colic@mail.example');
SET IDENTITY_INSERT dbo.Customers OFF;

-- STEP 3: Insert the products
SET IDENTITY_INSERT dbo.Products ON;
INSERT INTO dbo.Products (product_id, category_id, supplier_id, sku, product_name, unit_price, reorder_level)
VALUES
    (1, 1, 1, N'LAP-14-BAS', N'Laptop 14" Basic', 549.00, 5),
    (2, 1, 1, N'LAP-15-PRO', N'Laptop 15" Pro', 1199.00, 4),
    (3, 1, 2, N'DSK-MINI', N'Mini Desktop PC', 429.00, 4),
    (4, 1, 4, N'TAB-10', N'Tablet 10"', 239.00, 6),
    (5, 1, 2, N'DSK-WORK', N'Workstation PC', 1649.00, 2),
    (6, 2, 4, N'MOU-WL', N'Wireless Mouse', 19.99, 25),
    (7, 2, 4, N'KEY-MECH', N'Mechanical Keyboard', 79.90, 15),
    (8, 2, 4, N'KEY-WL', N'Wireless Keyboard', 34.90, 15),
    (9, 2, 4, N'HDS-USB', N'USB Headset', 44.50, 12),
    (10, 2, 1, N'CAM-HD', N'HD Webcam', 54.90, 10),
    (11, 3, 1, N'MON-24', N'Monitor 24"', 139.00, 8),
    (12, 3, 1, N'MON-27', N'Monitor 27" QHD', 259.00, 6),
    (13, 3, 2, N'MON-34', N'Monitor 34" Ultrawide', 449.00, 3),
    (14, 3, 4, N'MON-ARM', N'Monitor Arm', 39.90, 10),
    (15, 3, 4, N'MON-CLN', N'Screen Cleaning Kit', 8.90, 20),
    (16, 4, 5, N'RTR-AX', N'Wi-Fi 6 Router', 99.00, 8),
    (17, 4, 5, N'SWT-08', N'8-Port Switch', 29.90, 10),
    (18, 4, 5, N'SWT-24', N'24-Port Managed Switch', 219.00, 3),
    (19, 4, 5, N'CAB-2M', N'Network Cable 2 m', 4.50, 50),
    (20, 4, 5, N'CAB-10M', N'Network Cable 10 m', 11.90, 30),
    (21, 5, 2, N'SSD-1T', N'Internal SSD 1 TB', 74.90, 15),
    (22, 5, 2, N'SSD-2T', N'Internal SSD 2 TB', 134.90, 10),
    (23, 5, 6, N'EXT-2T', N'External Drive 2 TB', 84.90, 10),
    (24, 5, 6, N'USB-64', N'USB Stick 64 GB', 9.90, 40),
    (25, 5, 6, N'USB-256', N'USB Stick 256 GB', 24.90, 25),
    (26, 6, 3, N'PAP-A4', N'Paper A4, 500 Sheets', 5.20, 60),
    (27, 6, 3, N'CHR-ERG', N'Ergonomic Chair', 189.00, 4),
    (28, 6, 3, N'DSK-LMP', N'LED Desk Lamp', 32.50, 8),
    (29, 6, 3, N'PEN-10', N'Ballpoint Pens, Pack of 10', 4.90, 40),
    (30, 6, 3, N'SHR-08', N'Paper Shredder', 69.00, 4);
SET IDENTITY_INSERT dbo.Products OFF;

-- STEP 4: Insert the opening stock, before any order is shipped
INSERT INTO dbo.Inventory (product_id, quantity_on_hand, warehouse_bin_location)
VALUES
    (1, 16, N'A-01-07'),
    (2, 21, N'A-02-11'),
    (3, 18, N'A-03-07'),
    (4, 31, N'A-04-05'),
    (5, 10, N'A-05-06'),
    (6, 29, N'B-01-11'),
    (7, 61, N'B-02-10'),
    (8, 60, N'B-03-03'),
    (9, 48, N'B-04-01'),
    (10, 47, N'B-05-02'),
    (11, 29, N'C-01-03'),
    (12, 8, N'C-02-03'),
    (13, 4, N'C-03-04'),
    (14, 48, N'C-04-06'),
    (15, 97, N'C-05-03'),
    (16, 24, N'D-01-02'),
    (17, 51, N'D-02-09'),
    (18, 9, N'D-03-08'),
    (19, 37, N'D-04-04'),
    (20, 70, N'D-05-02'),
    (21, 13, N'E-01-03'),
    (22, 15, N'E-02-10'),
    (23, 31, N'E-03-09'),
    (24, 110, N'E-04-05'),
    (25, 79, N'E-05-12'),
    (26, 164, N'F-01-05'),
    (27, 8, N'F-02-12'),
    (28, 25, N'F-03-08'),
    (29, 83, N'F-04-06'),
    (30, 18, N'F-05-12');

-- STEP 5: Insert the orders, the default status is 'Pending'
SET IDENTITY_INSERT dbo.Orders ON;
INSERT INTO dbo.Orders (order_id, customer_id, order_date)
VALUES
    (1, 9, '20260704 11:12'),
    (2, 2, '20260707 16:34'),
    (3, 1, '20260709 15:05'),
    (4, 12, '20260713 14:05'),
    (5, 2, '20260718 10:55'),
    (6, 16, '20260721 12:34'),
    (7, 13, '20260723 11:05'),
    (8, 9, '20260727 10:20'),
    (9, 14, '20260801 08:12'),
    (10, 14, '20260802 13:20'),
    (11, 10, '20260806 14:41'),
    (12, 11, '20260810 09:41'),
    (13, 12, '20260814 13:34'),
    (14, 12, '20260816 10:05'),
    (15, 15, '20260820 16:12'),
    (16, 18, '20260823 13:20'),
    (17, 16, '20260828 16:34'),
    (18, 14, '20260831 16:55'),
    (19, 16, '20260905 15:20'),
    (20, 17, '20260907 11:34'),
    (21, 2, '20260911 16:05'),
    (22, 3, '20260913 11:41'),
    (23, 11, '20260917 10:12'),
    (24, 2, '20260921 09:12'),
    (25, 3, '20260926 10:20'),
    (26, 10, '20260929 09:34'),
    (27, 1, '20261002 15:34'),
    (28, 16, '20261005 12:41'),
    (29, 3, '20261009 16:34'),
    (30, 2, '20261011 09:12'),
    (31, 9, '20261017 12:55'),
    (32, 6, '20261020 12:12'),
    (33, 6, '20261023 16:12'),
    (34, 7, '20261026 13:34'),
    (35, 5, '20261029 10:41'),
    (36, 1, '20261101 17:05'),
    (37, 3, '20261107 14:55'),
    (38, 2, '20261108 10:12'),
    (39, 3, '20261112 17:41'),
    (40, 8, '20261115 16:55'),
    (41, 11, '20261119 16:55'),
    (42, 4, '20261122 09:41'),
    (43, 3, '20261126 12:20'),
    (44, 4, '20261130 09:55'),
    (45, 13, '20261205 17:55'),
    (46, 16, '20261207 15:34'),
    (47, 3, '20261211 17:12'),
    (48, 6, '20261215 15:55'),
    (49, 1, '20261218 10:41'),
    (50, 10, '20261220 10:12');
SET IDENTITY_INSERT dbo.Orders OFF;

-- STEP 6: Insert the order lines
-- Four products were cheaper before October (6, 11, 21 and 26). The old orders keep the old price.
INSERT INTO dbo.OrderDetails (order_id, product_id, quantity, unit_price)
VALUES
    (1, 10, 3, 54.90),
    (2, 3, 1, 429.00),
    (2, 21, 2, 69.90),
    (3, 7, 3, 79.90),
    (3, 27, 2, 189.00),
    (4, 7, 3, 79.90),
    (4, 12, 2, 259.00),
    (5, 1, 1, 549.00),
    (5, 2, 1, 1199.00),
    (5, 4, 2, 239.00),
    (5, 9, 6, 44.50),
    (6, 3, 1, 429.00),
    (6, 4, 3, 239.00),
    (6, 26, 20, 4.80),
    (7, 3, 1, 429.00),
    (7, 17, 6, 29.90),
    (7, 24, 27, 9.90),
    (7, 30, 1, 69.00),
    (8, 20, 2, 11.90),
    (8, 28, 1, 32.50),
    (9, 7, 3, 79.90),
    (9, 13, 1, 449.00),
    (9, 20, 2, 11.90),
    (9, 23, 3, 84.90),
    (10, 2, 1, 1199.00),
    (10, 21, 1, 69.90),
    (10, 26, 24, 4.80),
    (11, 1, 1, 549.00),
    (11, 9, 8, 44.50),
    (11, 13, 1, 449.00),
    (12, 8, 4, 34.90),
    (12, 11, 2, 129.00),
    (12, 25, 8, 24.90),
    (13, 2, 1, 1199.00),
    (13, 20, 6, 11.90),
    (14, 1, 1, 549.00),
    (14, 12, 1, 259.00),
    (14, 25, 8, 24.90),
    (14, 27, 1, 189.00),
    (15, 24, 5, 9.90),
    (15, 25, 3, 24.90),
    (16, 1, 1, 549.00),
    (16, 5, 1, 1649.00),
    (16, 8, 7, 34.90),
    (17, 13, 1, 449.00),
    (17, 30, 2, 69.00),
    (18, 17, 5, 29.90),
    (18, 20, 2, 11.90),
    (19, 5, 1, 1649.00),
    (19, 24, 19, 9.90),
    (20, 12, 2, 259.00),
    (20, 28, 3, 32.50),
    (21, 2, 1, 1199.00),
    (21, 9, 4, 44.50),
    (21, 17, 6, 29.90),
    (21, 21, 2, 69.90),
    (22, 10, 8, 54.90),
    (22, 23, 3, 84.90),
    (22, 27, 1, 189.00),
    (23, 1, 1, 549.00),
    (23, 29, 23, 4.90),
    (24, 8, 6, 34.90),
    (24, 9, 2, 44.50),
    (25, 4, 2, 239.00),
    (25, 5, 1, 1649.00),
    (26, 17, 1, 29.90),
    (27, 17, 2, 29.90),
    (27, 23, 3, 84.90),
    (27, 28, 3, 32.50),
    (28, 6, 8, 19.99),
    (28, 14, 8, 39.90),
    (28, 30, 3, 69.00),
    (29, 6, 4, 19.99),
    (29, 7, 2, 79.90),
    (30, 3, 1, 429.00),
    (30, 13, 1, 449.00),
    (30, 15, 29, 8.90),
    (31, 4, 3, 239.00),
    (31, 7, 1, 79.90),
    (31, 26, 28, 5.20),
    (32, 10, 8, 54.90),
    (32, 14, 2, 39.90),
    (32, 28, 6, 32.50),
    (33, 6, 6, 19.99),
    (33, 18, 2, 219.00),
    (33, 19, 9, 4.50),
    (33, 26, 5, 5.20),
    (34, 10, 3, 54.90),
    (34, 17, 2, 29.90),
    (35, 2, 1, 1199.00),
    (35, 4, 2, 239.00),
    (35, 17, 7, 29.90),
    (36, 7, 3, 79.90),
    (36, 20, 8, 11.90),
    (36, 27, 2, 189.00),
    (37, 23, 3, 84.90),
    (38, 16, 3, 99.00),
    (39, 6, 5, 19.99),
    (39, 8, 4, 34.90),
    (39, 10, 2, 54.90),
    (39, 21, 1, 74.90),
    (40, 14, 6, 39.90),
    (40, 15, 30, 8.90),
    (40, 19, 12, 4.50),
    (41, 2, 1, 1199.00),
    (41, 17, 8, 29.90),
    (42, 10, 1, 54.90),
    (43, 10, 7, 54.90),
    (43, 30, 3, 69.00),
    (44, 1, 1, 549.00),
    (44, 2, 1, 1199.00),
    (45, 6, 3, 19.99),
    (45, 25, 4, 24.90),
    (45, 28, 2, 32.50),
    (46, 1, 1, 549.00),
    (47, 18, 2, 219.00),
    (47, 26, 7, 5.20),
    (47, 30, 2, 69.00),
    (48, 10, 6, 54.90),
    (48, 17, 2, 29.90),
    (48, 25, 8, 24.90),
    (48, 27, 1, 189.00),
    (49, 2, 1, 1199.00),
    (49, 4, 2, 239.00),
    (49, 24, 10, 9.90),
    (49, 28, 4, 32.50),
    (50, 1, 1, 549.00),
    (50, 4, 1, 239.00);

-- STEP 7: Move the orders through their life cycle
-- Orders 45 to 50 are the newest, so they stay 'Pending' (except the cancelled one)
UPDATE dbo.Orders
SET status = 'Cancelled'
WHERE order_id IN (7, 19, 33, 46);

-- The trigger deducts the stock here, for all orders in one statement
UPDATE dbo.Orders
SET status = 'Shipped'
WHERE order_id <= 44
  AND status = 'Pending';

UPDATE dbo.Orders
SET status = 'Delivered'
WHERE order_id <= 38
  AND status = 'Shipped';

COMMIT TRANSACTION;

-- STEP 8: Check the number of rows
SELECT 'Categories' AS TableName, COUNT(*) AS RowsLoaded FROM dbo.Categories
UNION ALL SELECT 'Suppliers', COUNT(*) FROM dbo.Suppliers
UNION ALL SELECT 'Customers', COUNT(*) FROM dbo.Customers
UNION ALL SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL SELECT 'Inventory', COUNT(*) FROM dbo.Inventory
UNION ALL SELECT 'Orders', COUNT(*) FROM dbo.Orders
UNION ALL SELECT 'OrderDetails', COUNT(*) FROM dbo.OrderDetails;
GO

/* LOGIC EXPLANATION:
   1. ONE TRANSACTION: With XACT_ABORT ON an error rolls everything back.
   2. OPENING STOCK: The numbers in STEP 4 are higher than the stock after the script,
      because the trigger deducts the shipped orders in STEP 7.
   3. CANCELLED AND PENDING: These orders do not change the stock.
   4. PRICE HISTORY: OrderDetails.unit_price is the price at time of sale, so it can be
      different from Products.unit_price. */
