
/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables 
    if they already exist.
	  Run this script to re-define the DDL structure of 'bronze' Tables
===============================================================================
*/
IF OBJECT_ID('bronze.categories', 'U') IS NOT NULL
    DROP TABLE bronze.categories;
GO
CREATE TABLE bronze.categories (
    category_id       INT,
    category_name     NVARCHAR(50),
    description_      VARCHAR(100)
);
GO

IF OBJECT_ID('bronze.customers' , 'U') IS NOT NULL
     DROP TABLE bronze.customers;
GO 
CREATE TABLE bronze.customers (
    customer_id     NVARCHAR(50),
    company_name    NVARCHAR(50),
    contact_name    NVARCHAR(50),
    contact_title   NVARCHAR(50),
    address         NVARCHAR(50),
    city            NVARCHAR(50),
    region          NVARCHAR(50),
    postal_code     NVARCHAR(50),
    country         NVARCHAR(50),
    phone           NVARCHAR(50),
    fax             NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.employee_territories', 'U') IS NOT NULL
     DROP TABLE bronze.employee_territories;
GO
CREATE TABLE bronze.employee_territories(
    employee_id          INT,
    territory_id         INT
);
GO

IF OBJECT_ID('bronze.employees', 'U') IS NOT NULL
     DROP TABLE bronze.employees;
GO
CREATE TABLE bronze.employees (
    employee_id           INT,
    last_name             NVARCHAR(50),
    first_name            NVARCHAR(50),
    title                 NVARCHAR(50),
    title_of_courtesy     NVARCHAR(50),
    birth_date            DATE,
    hire_date             DATE,
    address               NVARCHAR(50),
    city                  NVARCHAR(50),
    region                NVARCHAR(50),
    postal_code           NVARCHAR(50),
    country               NVARCHAR(50),
    home_phone            NVARCHAR(50),
    extension             NVARCHAR(50),	
    notes                 NVARCHAR(400)
);
GO

IF OBJECT_ID('bronze.order_details', 'U') IS NOT NULL
     DROP TABLE bronze.order_details;
GO
CREATE TABLE bronze.order_details (
    order_id              INT,
    product_id            INT,
    unit_price            DECIMAL(5,2),
    quantity              INT,
    discount              DECIMAL(3,2)
);
GO


IF OBJECT_ID('bronze.orders', 'U') IS NOT NULL
     DROP TABLE bronze.orders;
GO
CREATE TABLE bronze.orders (
    order_id            INT,
    customer_id         NVARCHAR(50),
    employee_id         INT,
    order_date          DATE,
    required_date       DATE,
    shipped_date        DATE,
    ship_via            INT,
    freight             DECIMAL(6,2), 
    ship_name           NVARCHAR(50),
    ship_address        NVARCHAR(50),
    ship_city           NVARCHAR(50),
    ship_region         NVARCHAR(50),
    ship_postal_code    NVARCHAR(50),
    ship_country        NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.products', 'U') IS NOT NULL
     DROP TABLE bronze.products;
GO
CREATE TABLE bronze.products (
    product_id           INT,
    product_name         NVARCHAR(50),
    supplier_id          INT,
    category_id          INT,
    quantity_per_unit    NVARCHAR(50),
    unit_price           DECIMAL(5,2),
    units_in_stock       INT,
    units_on_order       INT,  
    reorder_level        INT,
    discontinued         INT
);
GO

IF OBJECT_ID('bronze.region', 'U') IS NOT NULL
     DROP TABLE bronze.region;
GO

CREATE TABLE bronze.region (
    region_id           INT,
    region_description  NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.shippers', 'U') IS NOT NULL
     DROP TABLE bronze.shippers;
GO
CREATE TABLE bronze.shippers (
    shipper_id           INT,
    company_name         NVARCHAR(50),
    phone                NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.suppliers', 'U') IS NOT NULL
     DROP TABLE bronze.suppliers;
GO
CREATE TABLE bronze.suppliers (
    supplier_id        INT,
    company_name       NVARCHAR(50),
    contact_name       NVARCHAR(50),
    contact_title      NVARCHAR(50),
    address            NVARCHAR(50),
    city               NVARCHAR(50),
    region             NVARCHAR(50),
    postal_code        NVARCHAR(50),
    country            NVARCHAR(50),
    phone              NVARCHAR(50),
    fax                NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.territories', 'U') IS NOT NULL
     DROP TABLE bronze.territories;
GO
CREATE TABLE bronze.territories (
    territory_id              INT,
    territory_description     NVARCHAR(50),
    region_id                 INT
);
GO


IF OBJECT_ID('bronze.us_states', 'U') IS NOT NULL
     DROP TABLE bronze.us_states;
GO
CREATE TABLE bronze.us_states (
    state_id            INT,
    state_name          NVARCHAR(50),
    state_abbr          NVARCHAR(50),
    state_region        NVARCHAR(50)
);
GO
