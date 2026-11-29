# Retail-Sales-Analysis-PostgreSQL
# Retail Sales Analysis

A PostgreSQL project that analyzes retail transaction data to understand sales performance, customer behavior, and product-category trends.

## Business Statement

A retail business wants to understand its sales performance, customer behavior, and product-category trends to identify opportunities for growth. This project analyzes transaction data with SQL to identify high-performing product categories, valuable customers, monthly sales trends, and purchasing patterns. The analysis supports data-driven business decisions.

## Project Objectives

- Analyze retail sales data using PostgreSQL.
- Evaluate sales performance across product categories.
- Explore customer demographics and purchasing behavior.
- Identify customer and time-based sales patterns.

## Dataset

The dataset contains retail transaction records with the following fields:

| Column | Description |
|---|---|
| Transaction ID | Unique identifier for each transaction |
| Sale Date | Date on which the transaction occurred |
| Sale Time | Time at which the transaction occurred |
| Customer ID | Unique identifier for each customer |
| Gender | Gender of the customer |
| Age | Age of the customer |
| Category | Product category purchased |
| Quantity | Number of units purchased |
| Price per Unit | Price of a single product unit |
| COGS | Cost of goods sold |
| Total Sale | Total sales amount for the transaction |

## Data Cleaning

Before analysis, the data is prepared by:

1. Identifying records with missing or `NULL` values.
2. Removing records with missing or blank values.
3. Standardizing gender values by replacing `M` with `Male` and `F` with `Female`.
4. Verifying the cleaned data before proceeding with analysis.

## SQL Analysis Questions

The project addresses the following business questions:

1. **Sales on a specific date**: Retrieve transactions made on November 5, 2022.
2. **Clothing sales analysis**: Identify Clothing transactions with quantities greater than 10 during November 2022.
3. **Sales performance by category**: Calculate total sales revenue and transaction counts for each category.
4. **Customer demographics**: Calculate the average age of customers purchasing Beauty products.
5. **High-value transactions**: Identify transactions with sales exceeding 1,000.
6. **Gender-based sales analysis**: Compare transaction counts by gender and product category.
7. **Monthly sales trends**: Identify the best-selling month in each year based on total revenue.
8. **Top five customers**: Identify customers with the highest total spending.
9. **Customer analysis by category**: Calculate the number of unique customers purchasing from each category.
10. **Sales by time shift**: Analyze transaction counts across Morning, Afternoon, and Evening shifts.

## Repository Purpose

This repository presents the SQL work for the **SQL Retail Sales Analysis** project. It is designed as a portfolio project that demonstrates how retail transaction data can be cleaned and analyzed in PostgreSQL to answer practical business questions.

## Technologies

- PostgreSQL
- SQL

