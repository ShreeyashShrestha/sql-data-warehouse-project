/*
====================================================================================
Quality Checks
====================================================================================
Script Purpose:
    This script performs various quality checks for data cocnsistency, accuracy, and standardization across the 'silver'
    schemas. It includes checks for:
    - NULL or duplicate primary key.
    - Unwanted spaces in string fields.
    - Data Standardization and consistency.
    - Invalid date ranges and orders.
    - Data consistency between related fields.

Usuage Notes:
    - Run these checks after data loading Silver Layer.
    - Investigate and resoive any discrepancies found during the checks.
====================================================================================
*/

-- ====================================================================================
-- Checking 'silver.crm_cust_info'
-- ====================================================================================
-- Check for nulls or duplicates in primary key
-- Expectation: No Results
SELECT
  cst_id,
  count(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL;

-- Checks for unwanted spaces
-- Expectation: No results
SELECT
  cst_key
FROM silver.crm_cust_info
WHERE cst_key != TRIM(cst_key);

-- Data Standardization and Consistency
SELECT DISTINCT
  cst_material status
FROM silver.crm_cust_info;

-- ====================================================================================
-- Checking 'silver.crm_prd_info'
-- ====================================================================================
select 
prd_id,
count(*)
from silver.crm_prd_info
group by prd_id
having count(*) > 1 or prd_id is null;

-- check for unwanted spaces
-- expectation: no results
SELECT
prd_nm
FROM silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);

-- check for Nulls or negative numbers
-- expectation: No results
SELECT 
prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;

-- Data Standardization & Consistency
SELECT DISTINCT prd_line
FROM silver.crm_prd_info

-- Check for AInvalid Date Orders
SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt

SELECT *
FROM silver.crm_prd_info;

-- ====================================================================================
-- Checking 'silver.crm_sales_details'
-- ====================================================================================

-- check for nulls or duplicates in primary key
-- expectation: no result

select 
cst_id,
count(*)
from silver.crm_cust_info
group by cst_id
having count(*) > 1 or cst_id is null;

-- check for unwanted spaces
-- expectation: No results
SELECT cst_first_name
from silver.crm_cust_info
where cst_first_name != TRIM(cst_first_name);

SELECT cst_last_name
from silver.crm_cust_info
where cst_last_name != TRIM(cst_last_name);

-- data standarization & consistency
SELECT DISTINCT cst_gender
FROM silver.crm_cust_info;

SELECT DISTINCT cst_material_status
FROM silver.crm_cust_info;

SELECT * FROM silver.crm_cust_info;

-- ====================================================================================
-- Checking 'silver.erp_cust_az12'
-- ====================================================================================

-- IDENTIFY OUT-OF-RANGE DATES

SELECT DISTINCT
bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01' OR bdate > GETDATE();

-- DATA STANDARDIZATION & CONSISTENCY
SELECT DISTINCT gen
FROM silver.erp_cust_az12;

SELECT * FROM silver.erp_cust_az12;

-- ====================================================================================
-- Checking 'silver.erp_loc_a101'
-- ====================================================================================

-- DATA STANDARDIZATION & CONSISTENCY

SELECT DISTINCT 
cntry as old_cntry,
CASE WHEN TRIM(cntry) = 'DE' THEN 'Germany'
	 WHEN TRIM(cntry) IN ('US', 'USA') THEN 'United States'
	 WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'n/a'
	 ELSE TRIM(cntry)
END AS cntry
FROM bronze.erp_loc_a101
ORDER BY cntry;

SELECT DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry;

SELECT * FROM silver.erp_loc_a101;

-- ====================================================================================
-- Checking 'silver.erp_px_cat_g1v2'
-- ====================================================================================

-- CHECK FOR UNWANTED SPACES
SELECT * FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance);

-- DATA STANDARDIZATION & COCNSISTENCY
SELECT DISTINCT
cat
FROM silver.erp_px_cat_g1v2;

SELECT DISTINCT
subcat
FROM silver.erp_px_cat_g1v2;

SELECT DISTINCT
maintenance
FROM silver.erp_px_cat_g1v2;

SELECT * FROM silver.erp_px_cat_g1v2;
