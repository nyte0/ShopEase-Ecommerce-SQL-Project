# ShopEase — E-commerce Order Management System

## Project Overview

ShopEase is a SQL-based E-commerce Order Management System developed using MySQL.

The project focuses on designing a relational database, managing e-commerce transactions, and performing business analysis using SQL queries.

## Business Objectives

- Manage customer and product information.
- Track customer orders and purchased products.
- Manage payment records and payment statuses.
- Analyse product sales and revenue.
- Monitor order statuses and cancellations.
- Generate useful business insights from database records.

## Database Structure

The project contains six relational tables:

1. **customers** — Stores customer information.
2. **categories** — Stores product categories.
3. **products** — Stores product details, prices and stock.
4. **orders** — Stores customer order information.
5. **order_items** — Stores products and quantities associated with orders.
6. **payments** — Stores payment methods, amounts and statuses.

## Entity Relationship Diagram

![ShopEase ER Diagram](shopease_er_diagram.png)

## SQL Concepts Used

- SELECT, WHERE, ORDER BY and LIMIT
- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- CASE Statements
- Window Functions
- Primary Keys and Foreign Keys
- Database Constraints

## Business Analysis

The project explores:

- Customer order behaviour
- Product-wise sales performance
- Category-wise revenue
- Payment method and payment status analysis
- Successful payment revenue
- Order cancellation analysis
- Best-selling product identification
- Product revenue ranking

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- GitHub

## Repository Contents

- `shopease_database.sql` — Database structure and sample data.
- `shopease.mwb` — MySQL Workbench database model.
- `shopease_er_diagram.png` — Database relationship diagram.
- `Analysis_Queries/` — SQL business analysis queries.
- `Results/` — Query outputs and analysis evidence.

## Project Purpose

This project was developed to gain practical experience in relational database design, SQL querying, data analysis and solving real-world business problems using MySQL.