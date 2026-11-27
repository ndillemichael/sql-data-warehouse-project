/*
==============================================================
Create Database and Schemas
==============================================================
Script Purpose:
This scripts creates a new database named 'Data_Warehouse' after checking if it already exists.
If the database exists, it is dropped and recreated. 
Additionally, the script sets three schemas within the database: 'bronze', 'silver', and 'gold'.

WARNING:
Running this script will drop the entire 'Data_Warehouse' database if it exists.
All data in the database will be permanently deleted. Proceed with caution and ensure you have 
proper backups before running this script.
*/
USE master;


GO
-- Drop and create the 'Data_Warehouse1' database
IF EXISTS (SELECT 1
           FROM   sys.databases
           WHERE  name = 'Data_Warehouse1')
    BEGIN
        ALTER DATABASE Data_Warehouse1
            SET SINGLE_USER 
            WITH ROLLBACK IMMEDIATE;
        DROP DATABASE Data_Warehouse1;
    END


GO
-- Create the 'Data_Warehouse' database
CREATE DATABASE Data_Warehouse1;


GO
USE Data_Warehouse1;


GO
-- Create Schemas
CREATE SCHEMA bronze;


GO
CREATE SCHEMA silver;


GO
CREATE SCHEMA gold;
