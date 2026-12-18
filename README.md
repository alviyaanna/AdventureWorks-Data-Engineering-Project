# AdventureWorks End-to-End Data Engineering Project

An end-to-end data engineering project built using **Azure Data Lake Storage Gen2, Azure Databricks, PySpark, Delta Lake, Databricks SQL, and Microsoft Power BI**.

This project demonstrates how raw business data can be ingested, transformed, validated, and modelled into analytical datasets to support business reporting and decision-making.

---

## Project Overview

The project implements a Medallion Architecture consisting of three data layers:

- **Bronze Layer:** Ingests raw AdventureWorks datasets into Delta format.
- **Silver Layer:** Cleans, transforms, and standardizes the ingested data.
- **Gold Layer:** Builds business-ready dimension and fact tables for analytical reporting.

The Gold layer is used to create business metrics, SQL queries, and interactive dashboards.

## Architecture

```text
AdventureWorks Source Data
          |
          v
Azure Data Lake Storage Gen2
          |
          v
     Bronze Layer
   (Raw Delta Data)
          |
          v
     Silver Layer
(Cleansed & Transformed)
          |
          v
      Gold Layer
 (Fact & Dimension Tables)
          |
          v
     Databricks SQL
  (Business Analysis)
          |
          v
    Metric Views
          |
          v
   Power BI Dashboard
```

**Orchestration:** Databricks Workflows automate the Bronze → Silver → Gold pipeline.

## Technologies Used

| Technology | Purpose |
|---|---|
| Azure Data Lake Storage Gen2 | Cloud data storage |
| Azure Databricks | Data engineering and processing |
| PySpark | Data ingestion and transformation |
| Delta Lake | Reliable data storage |
| Unity Catalog | Data governance and table management |
| Databricks SQL | Business queries and analysis |
| Metric Views | Reusable business metrics |
| Microsoft Power BI | Interactive data visualization |
| Databricks Workflows | Pipeline orchestration |

## Data Processing

### 1. Bronze Layer

- Ingested 10 source datasets.
- Stored data in Delta format.
- Added ingestion metadata:
  - `_ingestion_date`
  - `_source_file`
  - `_batch_id`

### 2. Silver Layer

- Cleaned and standardized source data.
- Combined yearly sales datasets into a unified sales table.
- Prepared data for analytical modelling.

### 3. Gold Layer

Created six analytical tables:

**Dimension Tables**
- `gold_dim_date`
- `gold_dim_customer`
- `gold_dim_product`
- `gold_dim_territory`

**Fact Tables**
- `gold_fact_sales`
- `gold_fact_returns`

Implemented business calculations including:
- Extended Revenue
- Extended Cost
- Gross Profit
- Return Value

## Business Analysis

The following business analyses were developed using Databricks SQL:

1. Revenue and Profit by Year
2. Revenue by Product Category
3. Return Rate by Product Category
4. Top 10 Customers by Revenue

## Power BI Dashboard

An interactive Power BI dashboard was developed using the Gold layer tables.

**Dashboard visualizations:**
- Revenue and Profit by Year
- Revenue by Category
- Return Rate by Category
- Top 10 Customers by Revenue

The dashboard provides an overview of sales performance, product categories, returns, and customer revenue.

## Pipeline Automation

Created a Databricks Workflow named `AdventureWorks_Pipeline_Job`.

The workflow contains three dependent tasks:

1. Bronze Ingestion
2. Silver Transformation
3. Gold Build

The pipeline was successfully executed, with all three tasks reporting a successful status.

## Project Structure

```text
AdventureWorks-Data-Engineering-Project/
│
├── notebooks/
│   ├── 01_Bronze_Ingestion.py
│   ├── 02_Silver_Transformations.py
│   └── 03_Gold_Build.py
│
├── sql/
│   └── AdventureWorks_Business_Queries.sql
│
├── powerbi/
│   └── AdventureWorks_Sales_Dashboard.pbix
│
├── screenshots/
│   ├── Bronze_Results.png
│   ├── Silver_Results.png
│   ├── Gold_Tables.png
│   ├── Validation.png
│   ├── Metric_Views.png
│   ├── Databricks_Dashboard.png
│   └── Pipeline_Succeeded.png
│
└── README.md
```

## Key Outcomes

- Implemented an end-to-end Medallion Architecture.
- Processed AdventureWorks data using PySpark and Delta Lake.
- Built a dimensional data model with fact and dimension tables.
- Developed reusable analytical metrics.
- Created SQL-based business analysis.
- Built interactive dashboards using Power BI.
- Automated the data pipeline using Databricks Workflows.

## Author

**AdventureWorks Data Engineering Project**

*Built as a hands-on project to demonstrate cloud data engineering, data transformation, analytical modelling, and business intelligence skills.*
