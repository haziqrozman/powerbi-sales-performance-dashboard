/*
================================================================================
Script  : 00_init_database.sql
Purpose : Creates the 'DataAnalytics' database, gold schema, and loads
          dimension and fact tables from CSV source files.
--------------------------------------------------------------------------------
WARNING : This script drops and recreates 'DataAnalytics'. All existing data
          will be permanently lost. Ensure backups exist before executing.
================================================================================
*/

USE master;
GO

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataAnalytics')
BEGIN
    ALTER DATABASE DataAnalytics SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataAnalytics;
END;
GO

CREATE DATABASE DataAnalytics;
GO

USE DataAnalytics;
GO

CREATE SCHEMA gold;
GO

CREATE TABLE gold.dim_customers(
    customer_key INT,
    customer_id INT,
    customer_number NVARCHAR(50),
    first_name NVARCHAR(50),
    last_name NVARCHAR(50),
    country NVARCHAR(50),
    marital_status NVARCHAR(50),
    gender NVARCHAR(50),
    birthdate DATE,
    create_date DATE
);
GO

CREATE TABLE gold.dim_products(
    product_key INT,
    product_id INT,
    product_number NVARCHAR(50),
    product_name NVARCHAR(50),
    category_id NVARCHAR(50),
    category NVARCHAR(50),
    sub_category NVARCHAR(50),
    product_line NVARCHAR(50),
    maintenance NVARCHAR(50),
    cost INT,
    start_date DATE
);
GO

CREATE TABLE gold.fact_sales(
    order_number NVARCHAR(50),
    product_key INT,
    customer_key INT,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    price INT,
    quantity TINYINT,
    sales_amount INT,
    date_created DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE gold.stg_fact_sales(
    order_number NVARCHAR(50),
    product_key INT,
    customer_key INT,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    price INT,
    quantity TINYINT,
    sales_amount INT
);
GO

BULK INSERT gold.dim_customers
FROM 'C:\Users\User\powerbi-sales-performance-dashboard\01_datasets\gold.dim_customers.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);
GO

BULK INSERT gold.dim_products
FROM 'C:\Users\User\powerbi-sales-performance-dashboard\01_datasets\gold.dim_products.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);
GO

BULK INSERT gold.stg_fact_sales
FROM 'C:\Users\User\powerbi-sales-performance-dashboard\01_datasets\gold.fact_sales.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);
GO

INSERT INTO gold.fact_sales (
    order_number,
    product_key,
    customer_key,
    order_date,
    shipping_date,
    due_date,
    price,
    quantity,
    sales_amount
)
SELECT
    order_number,
    product_key,
    customer_key,
    order_date,
    shipping_date,
    due_date,
    price,
    quantity,
    sales_amount
FROM gold.stg_fact_sales;
GO

DROP TABLE gold.stg_fact_sales;
GO