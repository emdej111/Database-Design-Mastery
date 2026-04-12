/*
===============================================================================
FILE NAME:    03-Check-Constraints-Integrity.sql
PROJECT:      SmartInventory System
AUTHOR:       emdej111 - Monika Jurak
DATE:         13-04-2026
DESCRIPTION:  Adding domain-level integrity rules using CHECK constraints.
===============================================================================
1. GOAL:       Prevent invalid data entries at the source.
2. TABLES:     dbo.Products, dbo.Orders.
3. LOGIC:      - Add CHECK (UnitPrice > 0) to prevent negative pricing.
               - Add CHECK (StockLevel >= 0) to ensure inventory logic.
               - Use Default values for 'CreatedAt' timestamps.
===============================================================================
*/
