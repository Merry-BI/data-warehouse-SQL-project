/*
===============================================================================
Script DDL : Création des tables Silver
===============================================================================
Objectif du script :
    Ce script crée les tables du schéma 'silver', en supprimant au préalable
    les tables existantes.
    Exécutez ce script pour redéfinir la structure DDL des tables 'silver'.
===============================================================================
*/


IF OBJECT_ID ('silver.crm_cust_info', 'U') IS NOT NULL 
	DROP TABLE silver.crm_cust_info ; 

CREATE TABLE silver.crm_cust_info(
	cst_id INT ,
	cst_key NVARCHAR(50),
	cst_firstname NVARCHAR(50),
	cst_lastname NVARCHAR (50),
	cst_material_status NVARCHAR(50),
	cst_gndr NVARCHAR(50),
	cst_create_date DATE,
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
use DataWarehouse;
IF OBJECT_ID ('silver.crm_prd_info', 'U') IS NOT NULL 
	DROP TABLE silver.crm_prd_info ; 

CREATE TABLE silver.crm_prd_info(
	prd_id INT ,
	cat_id NVARCHAR(50),
	prd_key NVARCHAR(50),
	prd_nm NVARCHAR(50),
	cst_coast INT,
	prd_line NVARCHAR(50),
	prd_start_date DATE,
	prd_end_date DATE,
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
USE Datawarehouse;
IF OBJECT_ID ('silver.crm_sales_details', 'U') IS NOT NULL 
	DROP TABLE silver.crm_sales_details ; 

CREATE TABLE silver.crm_sales_details(
	sls_ord_num NVARCHAR(50) ,
	sls_prd_key NVARCHAR(50),
	sls_cust_id INT,
	sls_order_dt DATE ,
	sls_ship_dt DATE,
	sls_due_dt DATE,
	sls_sales INT,
	sls_quantity INT  ,
	sls_price INT,
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);

IF OBJECT_ID ('silver.erp_LOC_A101', 'U') IS NOT NULL 
	DROP TABLE silver.erp_LOC_A101 ; 


CREATE TABLE silver.erp_LOC_A101(
	CID NVARCHAR (50),
	CNTRY NVARCHAR (50),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);

IF OBJECT_ID ('silver.erp_CUST_AZ12', 'U') IS NOT NULL 
	DROP TABLE silver.erp_CUST_AZ12 ; 

CREATE TABLE silver.erp_CUST_AZ12(
	CID NVARCHAR (50),
	BDATE DATE,
	GEN NVARCHAR (50),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);

IF OBJECT_ID ('silver.erp_PX_CAT_G1V2', 'U') IS NOT NULL 
	DROP TABLE silver.erp_PX_CAT_G1V2 ;

CREATE TABLE silver.erp_PX_CAT_G1V2(
	ID NVARCHAR (50),
	CAT NVARCHAR (50),
	SUBCAT NVARCHAR (50),
	MAINTENANCE NVARCHAR (50),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);


