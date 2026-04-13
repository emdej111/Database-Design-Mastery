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

-- 1. Create Categories Table
CREATE TABLE dbo.Categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY, -- INT is enough for thousands of categories
    category_name NVARCHAR(100) NOT NULL,      -- NVARCHAR supports international characters
    description NVARCHAR(MAX) NULL             -- MAX for longer text descriptions
);

-- 2. Create Products Table
CREATE TABLE dbo.Products (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    category_id INT NOT NULL,                  -- Foreign Key to Categories
    sku NVARCHAR(50) NOT NULL UNIQUE,          -- Stock Keeping Unit (Unique barcode/ID)
    product_name NVARCHAR(100) NOT NULL,       -- Supports special characters (e.g. č, ž, š)
    -- Financial Data Strategy
    unit_price DECIMAL(10,2) NOT NULL          -- Precision for money (10 digits total, 2 decimal)
        CONSTRAINT CK_Products_Price CHECK (unit_price >= 0),
    -- Storage Strategy
    reorder_level SMALLINT DEFAULT 10,         -- SMALLINT saves space for small numeric ranges
    is_active BIT DEFAULT 1,                   -- BIT is 0 or 1 (Boolean for Active/Inactive)

    -- Relationships
    CONSTRAINT FK_Products_Categories FOREIGN KEY (category_id)
        REFERENCES dbo.Categories(category_id)
);

-- 3. LOGIC SUMMARY:
-- - Used NVARCHAR instead of VARCHAR to ensure the system is globally ready.
-- - Used DECIMAL instead of FLOAT for unit_price to ensure 100% financial accuracy.
-- - Used SMALLINT for reorder_level as it rarely exceeds 32,767, saving disk space.
