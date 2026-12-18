# Azure Retail Data Engineering Project

## Project Overview

This project implements an end-to-end Retail Data Engineering solution using Microsoft Azure services and Power BI.

The main objective is to collect retail data from multiple sources, process and transform it through a Medallion Architecture (Bronze, Silver, and Gold), and create an interactive Power BI dashboard to analyze sales performance.

## Technologies Used

- Azure Data Factory (ADF)
- Azure Data Lake Storage Gen2 (ADLS)
- Azure Databricks
- Apache Spark / PySpark
- Azure SQL Database
- Power BI
- GitHub

## Project Architecture

The project follows the Medallion Architecture:

**1. Bronze Layer**
- Extracts data from Azure SQL Database and a GitHub API.
- Uses Azure Data Factory for data ingestion.
- Stores raw data in Azure Data Lake Storage Gen2.

**2. Silver Layer**
- Processes raw data using Azure Databricks and PySpark.
- Handles missing values and duplicates.
- Performs data cleaning and standardization.
- Joins transactions with products, stores, and customers.
- Stores cleaned data in Delta format.

**3. Gold Layer**
- Aggregates retail sales data.
- Calculates total sales, total quantity sold, and transaction counts.
- Creates a business-ready sales summary for reporting.

**4. Power BI**
- Connects to the Gold layer.
- Displays sales KPIs and interactive visualizations.
- Provides filters for location, category, and date.

## Power BI Dashboard

The dashboard includes:

- Total Sales
- Total Units Sold
- Total Transactions
- Average Transaction Value
- Monthly Sales Trend
- Sales by Store
- Sales by Category
- Top 5 Products by Sales
- Interactive Location, Category, and Date Filters

## Project Results

| Metric | Result |
|---|---:|
| Total Sales | ₹134,570.74 |
| Total Units Sold | 101 |
| Total Transactions | 30 |
| Distinct Customers | 21 |
| Products | 10 |
| Stores | 5 |
| Customers | 50 |

## Repository Structure

```text
Azure-Retail-Data-Engineering/
│
├── Screenshots/
│   ├── 01_Azure_SQL.png
│   ├── 02_ADF_Bronze.png
│   ├── 03_ADF_Master_Pipeline.png
│   ├── 04_ADLS_Bronze.png
│   ├── 05_Databricks_Silver.png
│   ├── 06_Databricks_Gold.png
│   ├── 07_PowerBI_Dashboard.png
│   └── 08_PowerBI_Filters.png
│
├── Notebooks/
│   ├── Retail_Data_Transformation.ipynb
│   ├── Retail_Silver_Transformation.ipynb
│   └── Retail_Gold_Analysis.ipynb
│
└── Retail_Sales_Dashboard.pbix
```

## Learning Outcomes

- Understanding Azure Data Engineering workflows.
- Building data pipelines using Azure Data Factory.
- Working with Azure Data Lake Storage Gen2.
- Performing ETL transformations using PySpark.
- Implementing Medallion Architecture.
- Creating interactive dashboards using Power BI.

## Conclusion

This project demonstrates an end-to-end retail data engineering workflow, from raw data ingestion to data transformation, aggregation, and business intelligence reporting.
