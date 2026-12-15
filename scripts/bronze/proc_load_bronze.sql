/*
===============================================================================
Procédure stockée : Chargement de la couche Bronze (Source -> Bronze)
===============================================================================
Objectif du script :
    Cette procédure stockée charge dans le schéma 'bronze' les données
    de fichiers CSV externes.
    Elle effectue les actions suivantes :
    - Vide les tables bronze (TRUNCATE) avant le chargement.
    - Charge les données des fichiers CSV dans les tables bronze
      avec la commande `BULK INSERT`.

Paramètres :
    Aucun.
    Cette procédure stockée ne prend aucun paramètre et ne renvoie aucune valeur.

Exemple d'utilisation :
    EXEC bronze.load_bronze;
===============================================================================
*/



CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN 
	DECLARE @start_loading DATETIME , @end_loading DATETIME, @start_time DATETIME , @end_time DATETIME;
	
	BEGIN TRY
		SET @start_loading= GETDATE();

		PRINT '============================================================================';
		PRINT 'Loading bronze layer';
		PRINT '============================================================================';

		PRINT '----------------------------------------------------------------------------';
		PRINT 'Loading  CRM System';
		PRINT '----------------------------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating The Table : bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info ; 

		PRINT '>> Inserting Data Into : bronze.crm_cust_info';
		BULK INSERT  bronze.crm_cust_info 
		FROM  'D:\Data_analytics\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH(
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK

		)
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds' ; 
		PRINT '>>----------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating The Table : bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info ;
	
		PRINT '>> Inserting Data Into : bronze.crm_cust_info';
		BULK INSERT  bronze.crm_cust_info 
		FROM  'D:\Data_analytics\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH(
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK

		)
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds' ; 
		PRINT '>>----------------------------------';

		SET @end_time = GETDATE();
		PRINT '>> Truncating The Table : bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details ; 

		PRINT '>> Inserting Data Into : bronze.crm_sales_details';
		BULK INSERT  bronze.crm_sales_details 
		FROM  'D:\Data_analytics\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH(
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK

		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds' ; 
		PRINT '>>----------------------------------';

		PRINT '----------------------------------------------------------------------------';
		PRINT 'Loading  ERP System';
		PRINT '----------------------------------------------------------------------------';
		SET @end_time = GETDATE();
		PRINT '>> Truncating The Table : bronze.erp_CUST_AZ12';

		TRUNCATE TABLE bronze.erp_CUST_AZ12 ; 
		PRINT '>> Inserting Data Into : bronze.erp_CUST_AZ12';
		BULK INSERT  bronze.erp_CUST_AZ12
		FROM  'D:\Data_analytics\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		WITH(
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK

		); 
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds' ; 
		PRINT '>>-----------------------------';

		SET @end_time = GETDATE();
		PRINT '>> Truncating The Table : ronze.erp_LOC_A101';
		TRUNCATE TABLE bronze.erp_LOC_A101 ; 

		PRINT '>> Inserting Data Into : bronze.erp_LOC_A101';
		BULK INSERT  bronze.erp_LOC_A101
		FROM  'D:\Data_analytics\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		WITH(
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK

		); 
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds' ; 
		PRINT '>>-----------------------------';

		SET @end_time = GETDATE();
		PRINT '>> Truncating The Table : bronze.erp_PX_CAT_G1V2';
		TRUNCATE TABLE bronze.erp_PX_CAT_G1V2 ; 

		PRINT '>> Inserting Data Into : bronze.erp_PX_CAT_G1V2';
		BULK INSERT  bronze.erp_PX_CAT_G1V2
		FROM  'D:\Data_analytics\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH(
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK

		); 
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds' ; 
		PRINT '>>-----------------------------';

		SET @end_loading = GETDATE();

		Print '============================================================';
		PRINT 'Loading bronze Layer is completed';
		PRINT '============================================================';

		PRINT 'Total Load Duration:  ' + CAST(DATEDIFF(second, @start_loading, @end_loading) AS NVARCHAR) + 'seconds';


	END TRY
	BEGIN CATCH 
		PRINT '=====================================================================';
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
		PRINT 'ERROR MESSAGE' + ERROR_MESSAGE();
		PRINT 'ERROR NUMBER' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'ERROR STATE' + CAST (ERROR_STATE() AS NVARCHAR);

		PRINT '=====================================================================';
	END CATCH 
END
