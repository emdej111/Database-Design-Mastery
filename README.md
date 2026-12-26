# SmartInventory: Database Design Mastery

This repository contains the database design of a **Smart Inventory System**. It covers the path from requirements analysis to a schema that you can create with one script, fill with sample data and query.

## Context & Origin
The structural goals and core requirements in this project are adapted and reformulated from a professional **Database Administrator (DBA)** course curriculum. 

While the fundamental database specifications were derived from the course assignments, the **architecture, data model and design decisions** in this repository are my own and fit the specific needs of the SmartInventory System.

## Quick Start
You need Docker and a Bash shell. Run the commands from the root of this repository.

**1. Start SQL Server 2022** (skip this if you already have a container called `sql2022`) and wait about 30 seconds:

```bash
docker run -d --name sql2022 -p 1433:1433 \
  -e ACCEPT_EULA=Y -e MSSQL_SA_PASSWORD='<a strong password>' \
  mcr.microsoft.com/mssql/server:2022-latest
```

**2. Create the database.** The script deletes an existing `SmartInventory` database first.

```bash
# Reads the password inside the container, so it is not typed in every command
run_sql() { docker exec -i sql2022 sh -c '/opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -b -W -d '"${1:-master}"; }

run_sql < 00-Create-Database.sql
```

**3. Load the sample data and run the demo queries:**

```bash
run_sql < 01-Sample-Data.sql
run_sql < 02-Demo-Queries.sql
```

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

## Tables

| Table | Purpose | References |
|---|---|---|
| `Categories` | Product groups | - |
| `Suppliers` | Companies that deliver the products | - |
| `Customers` | People who place orders | - |
| `Products` | Catalog with the current price and reorder level | `Categories`, `Suppliers` |
| `Inventory` | Current stock and warehouse location | `Products` |
| `Orders` | Order header with date and status | `Customers` |
| `OrderDetails` | Order lines, the junction table between orders and products | `Orders`, `Products` |

The trigger `trg_Orders_DeductStock` deducts the stock when an order changes to `Shipped`. It also allows only these status changes: `Pending` to `Shipped` or `Cancelled`, and `Shipped` to `Delivered`. Otherwise an order could be shipped twice and deduct its stock twice.

## Design Decisions

### Why is there no `total_amount` in `Orders`?
The conceptual model has a `total_amount` column, but the final schema calculates the total as `SUM(quantity * unit_price)` from `OrderDetails`. A saved total is faster to read, because no JOIN or SUM is needed. But it stores the same fact twice, so it can become different from the order lines when someone changes a line and forgets the total.

Calculating is safe here because `OrderDetails.unit_price` keeps the price at time of sale. When the price in `Products` changes, the totals of old orders stay the same.

### How the design changed between the phases
The phase folders show how the design developed, so some early names are different from the final schema:

| Early phases | Final schema | Reason |
|---|---|---|
| `Order_Items` | `OrderDetails` | One name for one table, already used by the view and the transactions |
| `line_price`, `unit_price_at_sale` | `OrderDetails.unit_price` | The same value had several names |
| `category` as a text column | `Categories` table | A category name is stored only once |
| Stock kept in `reorder_level` | `Inventory.quantity_on_hand` | The reorder level is a threshold, not the stock |
| `discount_amount`, `Supplier_City` | Not included | No requirement needs them |

## Schema Limitations
* **An order without lines is possible.** The business rules say that an order must have at least one line, but neither a `CHECK` nor a `FOREIGN KEY` can enforce this. A `CHECK` sees only the columns of its own row, and a `FOREIGN KEY` makes a line need its order, not the other way around. The order must also be inserted before its lines, so for a moment it is always empty. The rule belongs in a stored procedure that saves the order and its lines in one transaction.
* **A pending order does not reserve stock.** The stock is deducted at shipping, as the business rules require. Two pending orders can wait for the same last item, and the second one fails when it is shipped.
* **Changes after shipping do not correct the stock.** If the lines of a shipped order are changed or deleted, or the order itself is deleted, `Inventory` stays the same. Returns are not modelled.
* **One location per product.** `UNIQUE` on `Inventory.product_id` makes the relationship 1:1. More warehouses would need `UNIQUE` on the product and the location together.

## Project Roadmap
The project is organized into six phases. The scripts in the root folder are their result.

### 1. Requirements Analysis
* **Entity Identification:** Defining core business objects.
* **Business Rules:** Mapping real-world constraints to data logic.
* **User Stories:** Finding the tables and columns that each story needs.

### 2. Conceptual Modeling (ERD)
* **Core Entities:** Text description of the first model.
* **Relationship Definitions:** Establishing One-to-Many and Many-to-Many links.
* **Junction Tables:** Resolving complex relations for order line items.

### 3. Normalization Process
* **1NF:** Ensuring data atomicity (no comma-separated lists).
* **2NF:** Eliminating partial dependencies.
* **3NF:** Removing transitive dependencies.

### 4. Physical Schema Definition
* **Data Types Strategy:** Choosing between `NVARCHAR`, `DECIMAL`, `INT` and `SMALLINT`.
* **Integrity Rules:** Implementation of `PRIMARY KEY`, `FOREIGN KEY`, and `CHECK` constraints.

### 5. Performance Architecture
* **Indexing:** Clustered and Non-Clustered indexes. The two indexes in this script repeat the ones that `UNIQUE` already creates, so the final schema does not include them.
* **Abstraction Layer:** A view that simplifies order reporting for application developers.
* **Stored Procedures:** A procedure for deliveries and stock corrections.

### 6. Data Integrity & Transactions
* **ACID Properties:** Atomicity, Consistency, Isolation, and Durability explained on a checkout.
* **Error Handling:** Using `TRY...CATCH` blocks with `COMMIT` and `ROLLBACK` logic.
* **Concurrency Control:** Row locking with `UPDLOCK` and the `READ COMMITTED` isolation level.

### Running the phase scripts
* **Phases 02 and 04** create early versions of the same tables, so they are for reading and do not run on the finished database.
* **Phases 05 and 06** run on the finished database with the sample data, for example `run_sql SmartInventory < 05-Performance-Architecture/02-View-Abstraction-Layer.sql`. The view and the procedure can be created only once, and the phase 06 scripts add new orders. Run steps 2 and 3 again to reset everything.

---

## Tech Stack
* **Database:** Microsoft SQL Server 2022 (Docker) / T-SQL
* **Version Control:** Git & GitHub
* **Editor:** Vim (Linux/Bash environment)

## Author
**Monika Jurak** (emdej111)
* *Date:* April - December 2026

## My other repositories

- [SQL-Portfolio-AdventureWorks2022](https://github.com/emdej111/SQL-Portfolio-AdventureWorks2022) - working with someone else's database
- [Database-Design-Mastery](https://github.com/emdej111/Database-Design-Mastery) - designing my own **(this one)**
- [SmartInventory-Operations](https://github.com/emdej111/SmartInventory-Operations) - keeping it running in production
- [Oracle-to-SQLServer-Migration](https://github.com/emdej111/Oracle-to-SQLServer-Migration) - migrating between two databases
