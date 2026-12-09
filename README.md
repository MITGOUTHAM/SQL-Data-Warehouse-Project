# End-to-End SQL Data Warehouse | PostgreSQL



\


## 📌 Project Overview

This project implements an end-to-end SQL Data Warehouse using **PostgreSQL**, based on the Data Warehouse project by DataWithBaraa.

The objective is to consolidate data from two different source systems, Customer Relationship Management (CRM) and Enterprise Resource Planning (ERP), into a centralized analytical data warehouse.

The project follows the **Medallion Architecture (Bronze, Silver, and Gold)** to organize data ingestion, cleansing, transformation, integration, and analytical modeling.

The original SQL Server implementation has been adapted to PostgreSQL, using PostgreSQL-compatible SQL syntax and database features.

The final Gold layer follows a Star Schema dimensional model, enabling analytical reporting across customer behavior, product performance, and sales trends.

## 🎯 Project Objectives

- Build a centralized SQL Data Warehouse using PostgreSQL.
- Integrate data from CRM and ERP source systems.
- Implement Bronze, Silver, and Gold layers using Medallion Architecture.
- Perform data cleansing, standardization, and validation using SQL.
- Identify and resolve duplicate records and inconsistent data.
- Integrate customer, product, sales, and geographical information.
- Implement dimensional modeling using fact and dimension tables.
- Design a Star Schema for analytical querying and reporting.

## 🏗️ Data Architecture – Medallion Architecture

The data warehouse follows a three-layer architecture.

```mermaid
flowchart TD
    A["CRM Source System<br/>CSV Files"]
    B["ERP Source System<br/>CSV Files"]

    A --> C["BRONZE LAYER"]
    B --> C

    C --> D["SILVER LAYER"]
    D --> E["GOLD LAYER"]

    C --> C1["Raw Data Ingestion"]
    D --> D1["Data Cleansing"]
    D --> D2["Data Standardization"]
    D --> D3["Data Validation"]
    D --> D4["Data Integration"]

    E --> E1["Dimension Tables"]
    E --> E2["Fact Tables"]
    E1 --> F["Analytical Queries"]
    E2 --> F
    F --> G["Business Insights & Reporting"]
```

### 🥉 Bronze Layer – Raw Data Ingestion

The Bronze layer stores raw data from CRM and ERP source systems.

**Activities:**

- Created the Bronze schema in PostgreSQL.
- Designed raw tables corresponding to the source CSV datasets.
- Loaded CRM and ERP datasets into PostgreSQL.
- Preserved source data structures and original values.
- Maintained raw data as the foundation for downstream transformations.

**Source Tables:**

| Source System | Table             |
| ------------- | ----------------- |
| CRM           | crm_cust_info     |
| CRM           | crm_prd_info      |
| CRM           | crm_sales_details |
| ERP           | erp_cust_az12     |
| ERP           | erp_loc_a101      |
| ERP           | erp_px_cat_g1v2   |

### 🥈 Silver Layer – Data Cleansing & Transformation

The Silver layer transforms raw Bronze data into clean, consistent, and standardized datasets.

**Data transformation activities:**

- Removed duplicate customer and product records using SQL window functions.
- Standardized customer names, gender, and marital status.
- Cleaned and standardized product identifiers and attributes.
- Converted integer-based date values into PostgreSQL DATE formats.
- Handled NULL values and invalid records.
- Validated sales amounts, quantities, and prices.
- Standardized customer IDs and country information.
- Integrated CRM and ERP datasets using SQL JOIN operations.
- Applied business rules to improve data consistency and reliability.

**SQL techniques:**

- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER, RANK)
- CASE WHEN expressions
- INNER JOIN, LEFT JOIN
- CAST and TO_DATE
- COALESCE and NULL handling
- TRIM, UPPER, LOWER
- Aggregate Functions
- Data Quality Validation

### 🥇 Gold Layer – Dimensional Modeling

The Gold layer contains business-ready datasets designed for analytical queries and reporting.

Implemented a Star Schema consisting of fact and dimension tables.

**Dimension Tables**

| Table              | Description                                                 |
| ------------------ | ----------------------------------------------------------- |
| gold.dim_customers | Customer demographics and geographical details              |
| gold.dim_products  | Product information, categories, subcategories, and pricing |

**Fact Table**

| Table           | Description                                                                             |
| --------------- | --------------------------------------------------------------------------------------- |
| gold.fact_sales | Sales transactions containing customer, product, order, quantity, and sales information |

### ⭐ Star Schema Data Model

```mermaid
erDiagram
    DIM_CUSTOMERS ||--o{ FACT_SALES : customer_key
    DIM_PRODUCTS ||--o{ FACT_SALES : product_key

    DIM_CUSTOMERS {
        int customer_key PK
        int customer_id
        string customer_number
        string first_name
        string last_name
        string gender
        string country
    }

    DIM_PRODUCTS {
        int product_key PK
        int product_id
        string product_number
        string product_name
        string category
        string subcategory
        int cost
    }

    FACT_SALES {
        string order_number
        int customer_key FK
        int product_key FK
        date order_date
        date shipping_date
        date due_date
        int quantity
        int sales_amount
        int price
    }
```

## 🛠️ Technology Stack

| Category            | Technology             |
| ------------------- | ---------------------- |
| Database            | PostgreSQL             |
| Query Language      | SQL                    |
| Database Management | pgAdmin                |
| Architecture        | Medallion Architecture |
| Data Integration    | ETL                    |
| Data Transformation | PostgreSQL SQL         |
| Data Modeling       | Dimensional Modeling   |
| Schema Design       | Star Schema            |
| Version Control     | Git, GitHub            |

##

## 📊 Business Analysis Areas

The Gold layer supports analytical queries across three major business areas:

**1. Customer Analysis**

- Customer demographics and geographical distribution.
- Customer segmentation.
- Customer purchasing behavior.

**2. Product Analysis**

- Product category and subcategory performance.
- Product pricing and cost analysis.
- Product sales contribution.

**3. Sales Analysis**

- Sales performance and revenue trends.
- Order quantity analysis.
- Customer and product sales comparisons.

## 🚀 Key Skills Demonstrated

- PostgreSQL Database Development
- End-to-End SQL Data Warehousing
- Medallion Architecture
- ETL Data Processing
- Data Cleansing and Standardization
- Data Quality Validation
- Advanced SQL and Window Functions
- CRM and ERP Data Integration
- Dimensional Modeling
- Star Schema Design
- Fact and Dimension Table Development

##
