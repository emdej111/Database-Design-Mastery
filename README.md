# SmartInventory: Database Design Mastery

This repository contains a professional-grade database design for a **Smart Inventory System**. It covers the entire lifecycle of database engineering, from initial requirements analysis to advanced performance optimization and transactional integrity.

## Context & Origin
The structural goals and core requirements in this project are adapted and reformulated from a professional **Database Administrator (DBA)** course curriculum. 

While the fundamental database specifications were derived from the course assignments, all **architectural designs, SQL scripts, performance optimizations, and transactional safety layers** in this repository were implemented from scratch to fit the specific needs of the SmartInventory System.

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
