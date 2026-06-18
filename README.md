# 🛒 Enterprise E-Commerce Data Layer (Core DB)

A production-ready, highly scalable relational database architecture designed for a modern e-commerce platform. This project serves as the robust data layer, ready to be integrated with a Java Spring Boot backend.

## 🚀 Engineering Decisions & Architecture

This is not a basic academic project. It is built with enterprise standards in mind:

- **Scalability:** Primary keys utilize `BIGINT` to prevent system failure as the platform scales.
- **Performance Optimization:** Strategic B-Tree indexes are applied on high-cardinality columns (`email`, `sku`, `category_id`, `status`).
- **Data Integrity:** Strict constraints (`FOREIGN KEY`, `CHECK`), `ENUM` data types for status management, and precision numerics (`DECIMAL(12,2)`) for financial calculations.
- **Auditability:** Automated `created_at` and `updated_at` timestamps on all critical entities.
- **Transactional Reliability:** Queries simulate `ACID` compliant transactions (e.g., inventory deduction + order creation).

## 🗄️ Schema Overview

1. **`users`**: Secure account management structure.
2. **`categories`**: Inventory categorization with SEO-friendly slugs.
3. **`products`**: Inventory management strictly bound by SKUs and Categories.
4. **`orders`**: Track user purchases, statuses, and total financials.
5. **`order_items`**: Line-item normalization recording historical unit prices.

## ⚙️ How to Execute

To test this architecture locally, execute the SQL scripts in the following exact order:

1. `source 01_schema.sql;` — Generates the optimized DDL.
2. `source 02_seed.sql;` — Populates realistic mock data for testing.
3. `source 03_queries.sql;` — Runs business analytics (CTEs, Window Functions, Transactions).
4. `source 04_reset.sql;` — Safely truncates tables while respecting foreign key constraints.
