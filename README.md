# E-Commerce Analytics with dbt & Snowflake

This project demonstrates a modern data platform built on **Snowflake** and modeled using **dbt (data build tool)**. It transforms raw e-commerce data into clean, business-ready dimensions and fact tables using dbt best practices.

# Project Overview
The goal of this project is to analyze customer behavior and financial performance. It handles raw transactional data and builds a dimensional model (Star Schema) to calculate key business metrics such as **Customer Lifetime Value (CLTV)**.

# Architecture & Data Modeling
The project follows a multi-layered dbt architecture:
- **Staging Layer:** Cleanses raw source data, renames columns for standard analytics use, and handles data type casting.
- **Marts Layer:** Contains final business tables:
  - `dim_customers`: Aggregated customer table with calculated lifetime value and order frequencies.
  - `fct_order_items`: Fact table tracking individual items sold within orders.
  - `fct_payments`: Fact table containing only successful payment transactions.

# Tech Stack
- **Data Warehouse:** Snowflake
- **Data Transformation:** dbt (Core/Cloud)
- **Database Objects:** Identity keys, timestamps for incremental tracking.

# Data Quality & Testing
Data integrity is maintained using built-in and custom dbt tests:
- **Generic Tests:** Ensured primary key uniqueness and non-null values in core dimension and fact tables.
- **Singular Test:** A custom SQL test (`assert_payment_amount_is_positive.sql`) was written to ensure that no processed payment has a negative or zero value.

# How to Run the Project
1. Clone this repository.
2. Configure your `profiles.yml` with Snowflake credentials.
3. Run `dbt run` to build the models.
4. Run `dbt test` to execute data quality checks.

