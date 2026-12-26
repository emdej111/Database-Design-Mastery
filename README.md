# SmartInventory: Database Design Mastery

This repository contains a professional-grade database design for a **Smart Inventory System**. It covers the entire lifecycle of database engineering, from initial requirements analysis to advanced performance optimization and transactional integrity.

## Context & Origin
The structural goals and core requirements in this project are adapted and reformulated from a professional **Database Administrator (DBA)** course curriculum. 

While the fundamental database specifications were derived from the course assignments, all **architectural designs, SQL scripts, performance optimizations, and transactional safety layers** in this repository were implemented from scratch to fit the specific needs of the SmartInventory System.

## Entity Relationship Diagram

```mermaid
erDiagram
    Categories ||--o{ Products : "groups"
    Suppliers ||--o{ Products : "supplies"
    Products ||--o| Inventory : "is stocked as"
    Customers ||--o{ Orders : "places"
    Orders ||--o{ OrderDetails : "contains"
    Products ||--o{ OrderDetails : "is sold in"

    Categories {
        int category_id PK
        nvarchar category_name UK
        nvarchar description
    }
    Suppliers {
        int supplier_id PK
        nvarchar company_name
        nvarchar contact_email
        smallint lead_time_days
    }
    Customers {
        int customer_id PK
        nvarchar first_name
        nvarchar last_name
        nvarchar email UK
    }
    Products {
        int product_id PK
        int category_id FK
        int supplier_id FK
        nvarchar sku UK
        nvarchar product_name
        decimal unit_price "current price"
        smallint reorder_level "threshold, not stock"
        bit is_active
    }
    Inventory {
        int inventory_id PK
        int product_id FK, UK
        int quantity_on_hand
        nvarchar warehouse_bin_location
    }
    Orders {
        int order_id PK
        int customer_id FK
        datetime order_date
        nvarchar status
        datetime2 created_at
    }
    OrderDetails {
        int order_detail_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price "price at time of sale"
    }
```

The diagram shows what the database really enforces. An order can exist without lines and a product without an `Inventory` row, so those sides are "zero or more" and "zero or one".

## Project Roadmap
The project is organized into six logical phases:

### 1. Requirements Analysis
* **Entity Identification:** Defining core business objects.
* **Business Rules:** Mapping real-world constraints to data logic.

### 2. Conceptual Modeling (ERD)
* **Relationship Definitions:** Establishing One-to-Many and Many-to-Many links.
* **Junction Tables:** Resolving complex relations for order line items.

### 3. Normalization Process
* **1NF:** Ensuring data atomicity (no comma-separated lists).
* **2NF:** Eliminating partial dependencies.
* **3NF:** Removing transitive dependencies to ensure 100% data independence.

### 4. Physical Schema Definition
* **Data Types Strategy:** Optimized storage using `NVARCHAR`, `DECIMAL`, and `SMALLINT`.
* **Integrity Rules:** Implementation of `PRIMARY KEY`, `FOREIGN KEY`, and `CHECK` constraints.

### 5. Performance Architecture
* **Indexing:** Strategic use of Clustered and Non-Clustered indexes for fast lookups.
* **Abstraction Layer:** Creating SQL Views to simplify complex reporting for application developers.
* **Stored Procedures:** Encapsulating business logic (e.g., stock updates) within the database engine.

### 6. Data Integrity & Transactions
* **ACID Implementation:** Ensuring Atomicity, Consistency, Isolation, and Durability.
* **Error Handling:** Using `TRY...CATCH` blocks with `COMMIT` and `ROLLBACK` logic.
* **Concurrency Control:** Managing simultaneous access with Row Locking and Isolation Levels.

---

## Tech Stack
* **Database:** MS SQL Server / T-SQL
* **Version Control:** Git & GitHub
* **Editor:** Vim (Linux/Bash environment)

## Author
**Monika Jurak** (emdej111)
* *Date:* April 2026
