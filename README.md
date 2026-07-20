## E-Commerce Database Project
A relational database design and implementation for an e-commerce platform 
built as a database systems course project. 
The project covers the full development lifecycle 
from business requirements and ER modeling to relational mapping and implementation in MySQL via XAMPP/phpMyAdmin. 
The schema handles core e-commerce entities including 
customers (with multiple addresses/phone numbers), products, categories, suppliers, orders, order items, payments, and reviews, with appropriate many-to-many relationships resolved through junction tables.

## Repository Contents

- **`E-Commerce Shop UI.zip`** — Front-end UI mockup/prototype for the e-commerce shop.
- **`Entity Relational Diagram.drawio`** — ER diagram (editable in draw.io) modeling entities like Customer, Order, Product, Category, Supplier, Payment, and Review, along with their relationships and cardinalities.
- **`Relational Mapping.drawio`** — Relational schema mapped from the ER diagram, showing tables, primary/foreign keys, and junction tables (e.g., Customer_Address, Customer_Phone, Places, Belongs_to).
- **`[Phase 3] E-Commerce.pdf`** — Project report covering business rules, the ER diagram, relational mapping, and XAMPP/phpMyAdmin CRUD operation screenshots (Create, Insert, Update, Delete).
- **`e-commerce.sql`** — SQL script to create and populate the database schema (tables, keys, constraints, and sample data) importable directly into MySQL/XAMPP.
