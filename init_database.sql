
/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse_Northwind' after checking if it already exists. 
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas 
    within the database: 'bronze', 'silver', and 'gold'.
	
WARNING:
    Running this script will drop the entire 'DataWarehouse_Northwind' database if it exists. 
    All data in the database will be permanently deleted. Proceed with caution 
    and ensure you have proper backups before running this script.
*/

USE master;
GO

-- Drop and recreate the 'DataWarehouse_Northwind' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse_Northwind')
BEGIN
    ALTER DATABASE DataWarehouse_Northwind SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse_Northwind;
END;
GO

-- Create the 'DataWarehouse_Northwind' database
CREATE DATABASE DataWarehouse_Northwind;
GO

USE DataWarehouse_Northwind;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
