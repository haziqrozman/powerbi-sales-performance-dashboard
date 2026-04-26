# Sales Performance & Customer Insights Dashboard using Power BI

## Project Overview

A Power BI dashboard delivering an interactive overview of sales trends, product performance, and customer behavior for business intelligence consumption.

| Detail | Description |
|---|---|
| **Tool** | Microsoft Power BI |
| Data Source | DataWarehouse database, Gold Layer — [sql-data-warehouse-project](https://github.com/haziqrozman/sql-data-warehouse-project) |
| Datasets | [View Datasets](https://github.com/haziqrozman/powerbi-sales-performance-dashboard/tree/main/01_datasets) |

---

## Dashboard Preview

![](03_dashboard/dashboard-preview.gif)

---

## Repository Structure

```
powerbi-sales-performance-dashboard/
│
├── 01_datasets/                          # Source data — exported from sql-data-warehouse-project
│   ├── 00_init_database.sql
│   ├── gold.dim_customers.csv
│   ├── gold.dim_products.csv
│   └── gold.fact_sales.csv
│
├── 02_icons/                             # Custom icons
│   ├── average-order-value_icon.png
│   ├── filter-icon.png
│   ├── gross-profit-icon.png
│   ├── last-refresh-icon.png
│   ├── total-customers-icon.png
│   ├── total-orders-icon.png
│   ├── total-quantity-icon.png
│   └── total-sales-icon.png
│
├── 03_dashboard/                         # Power BI dashboard file and preview
│   ├── sales-performance-dashboard.pbix
│   └── dashboard-preview.gif
│
├── LICENSE
└── README.md
```

---

## Project Epics

### 0. Data Source
The analytics datasets are the Gold Layer tables from the `DataWarehouse` database, sourced from [sql-data-warehouse-project](https://github.com/haziqrozman/sql-data-warehouse-project) as the analytics-ready data source for this project.

- Initialise DataAnalytics Database & Load Gold Layer Datasets — [00_init_database.sql](https://github.com/haziqrozman/powerbi-sales-performance-dashboard/blob/main/01_datasets/00_init_database.sql)

### 1. Icon Design
Design and create custom icons for the dashboard interface. — [02_icons](https://github.com/haziqrozman/powerbi-sales-performance-dashboard/tree/main/02_icons)

### 2. Dashboard Development
Develop an interactive dashboard covering data modelling, DAX measures, and visual design using Power BI Desktop — [sales-performance-dashboard.pbix](https://github.com/haziqrozman/powerbi-sales-performance-dashboard/blob/main/03_dashboard/sales-performance-dashboard.pbix)

- Connect to DataAnalytics Database & Import Gold Layer Tables from SQL Server
- Create `DateTable` using `CALENDAR()` and `ADDCOLUMNS()` with Year, Month, and YearMonth derived columns for time intelligence support
- Manage Star Schema Relationships across `gold fact_sales`, `gold dim_customers`, `gold dim_products`, and `DateTable`
- Create Core KPI Measures: `Total Sales`, `Total Orders`, `Total Quantity`, `Total Customers`, `Average Order Value`, `Gross Profit`
- Create Year-over-Year Variance Measures: `Sales YoY %`, `Orders YoY %`, `Quantity YoY %`, `Customers YoY %`, `AOV YoY %`, and `Profit YoY %`
- Create Ratio Measures: `Margin %`, and `% of Total Sales`
- Build KPI Cards, Sales Trend Line Chart, Sales by Category, Sales by Country, and Top 10 Products by Sales visuals
- Implement Slicer Panel for Year, Country, Category, Sub Category, Gender, and Marital Status
- Configure `Clear All Filter` Action Button
---

## Get in Touch

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/haziqrozman/)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:haziqrozman99@gmail.com)
