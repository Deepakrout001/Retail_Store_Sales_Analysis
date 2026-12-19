## Retail_Store_Sales_Analysis

This GitHub repository contains an end-to-end SQL project built around a retail store database named "Retail_store". It brings together the database setup, sample data, question list, SQL queries, and a full report with outputs and explanations.

# What is included:

Data_Insertion_Queries.sql: Insert statements that load sample records into the database, covering 30 customers, 50 products across 5 categories, 400 orders, 1,201 order items, 400 payments, and 50 product reviews.

Retail_store_data_analysis_queries.sql: The SQL script that creates the database and tables, runs basic checks, and answers the Level 1 to Level 6 analysis questions.

Questions.pdf: The problem set grouped into six difficulty levels with business context for each question.

Retail_Store_Analysis.pdf: A 26-page report covering objectives, table structures, an ER diagram, queries, outputs, and explanations.

# Database tables:

customers: customer_id, name, email, phone, created_at

products: product_id, name, category, price, stock_quantity, added_on

orders: order_id, customer_id, order_date, status, total_amount

order_items: order_item_id, order_id, product_id, quantity, item_price

payments: payment_id, order_id, payment_date, amount_paid, method

product_reviews: review_id, product_id, customer_id, rating, review_text, review_date

# ER Diagram:
<img width="757" height="522" alt="ER Diagram" src="https://github.com/user-attachments/assets/3b83dc71-3da1-4189-bd6f-e4bb77dc168f" />

# How to use it:

- Load both SQL files
- Open "Data_Insertion_Queries" and Run all to create Database and table and insert data into respective table.
- In "Retail_store_data_analysis_queries" file run each queries to find analysis of each business questions.

# Author
Deepakjyoti Rout
