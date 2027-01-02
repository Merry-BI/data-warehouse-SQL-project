/*
===============================================================================
Script DDL : Création des vues Gold
===============================================================================
Objectif du script :
    Ce script crée les vues de la couche Gold dans l'entrepôt de données.
    La couche Gold représente les tables finales de dimensions et de faits (schéma en étoile).

    Chaque vue effectue des transformations et combine les données de la couche Silver
    afin de produire un jeu de données propre, enrichi et prêt à l'emploi pour le métier.

Utilisation :
    - Ces vues peuvent être interrogées directement pour l'analyse et le reporting.
===============================================================================
*/

--=============================================================================
---Create dimension gold.dim_customers
--=============================================================================
IF OBJECT_ID ('gold.dim_customers', 'V') IS NOT NULL 
	DROP VIEW  gold.dim_customers ; 

GO

CREATE VIEW gold.dim_customers AS 
SELECT
	ROW_NUMBER() OVER (ORDER BY cst_id) AS customer_key,
	ci.cst_id AS customer_id,
	ci.cst_key AS customer_number,
	ci.cst_firstname AS first_name,
	ci.cst_lastname AS last_name,
	la.CNTRY AS country,
	ci.cst_material_status AS marital_status,
	CASE WHEN ci.cst_gndr != 'unknown' THEN ci.cst_gndr  -- CRM is the master for gender info 
		 ELSE COALESCE(ca.GEN, 'unknown')
	END AS gender, 
	ca.bdate AS birthdate,
	ci.cst_create_date AS create_date
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_CUST_AZ12 ca
on ci.cst_key = ca.CID
LEFT JOIN silver.erp_LOC_A101 la 
ON  ci.cst_key = la.CID ;

GO

--=============================================================================
---Create dimension gold.dim_products
--=============================================================================

IF OBJECT_ID ('gold.dim_products', 'V') IS NOT NULL 
	DROP VIEW   gold.dim_products ; 
GO

CREATE VIEW gold.dim_products AS 

SELECT 
	ROW_NUMBER() OVER(ORDER BY pr.prd_start_date, pr.prd_key)  product_key,
	pr.prd_id AS product_id,
	pr.prd_key AS product_number,	
	pr.prd_nm AS product_name,
	pr.cat_id AS category_id,
	pc.CAT AS category,
	pc.SUBCAT AS subcatory,
	pc.maintenance ,
	pr.cst_coast AS coast,
	pr.prd_line AS product_line,
	pr.prd_start_date AS start_date
FROM silver.crm_prd_info pr
LEFT JOIN silver.erp_PX_CAT_G1V2 pc
ON pr.cat_id = pc.ID
where prd_end_date is NULL ; -- filter out all historical data 

GO

--=============================================================================
---Create dimension gold.dim_products
--=============================================================================

IF OBJECT_ID ('gold.fact_sales', 'V') IS NOT NULL 
	DROP VIEW  gold.fact_sales ; 

GO

CREATE VIEW gold.fact_sales AS 

SELECT 
       sls_ord_num AS order_number,
       pr.product_key,
       cr.customer_key
      ,sls_order_dt AS order_date
      ,sls_ship_dt AS shipping_date
      ,sls_due_dt AS due_date
      ,sls_sales AS sales_amount
      ,sls_quantity AS quantity
      ,sls_price AS price
   
  FROM silver.crm_sales_details sd
  LEFT JOIN gold.dim_customers cr
  ON sd.sls_cust_id = cr.customer_id
  left join gold.dim_products pr
  ON sd.sls_prd_key = pr.product_number; 





