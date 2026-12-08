-- See is there any new data not registerd under crm_cust_info and crm_prd_info tables

SELECT
*
FROM bronze.crm_sales_details
WHERE 
sls_prd_key NOT IN (
SELECT 
prd_key
FROM silver.crm_prd_info
)
AND
sls_cust_id NOT IN (
SELECT
cst_id
FROM silver.crm_cust_info
);

-- Check Data Normalization

SELECT
*
FROM bronze.crm_sales_details
WHERE sls_ord_num != TRIM(sls_ord_num);

SELECT
*
FROM bronze.crm_sales_details
WHERE sls_prd_key != TRIM(sls_prd_key);

-- Check Data Validation

SELECT 
*
FROM bronze.crm_sales_details
WHERE sls_price < 0 OR sls_price IS NULL;

SELECT
*
FROM bronze.crm_sales_details
WHERE sls_quantity < 0 OR sls_quantity IS NULL;

SELECT 
*
FROM bronze.crm_sales_details
WHERE sls_sales < 0 OR sls_sales IS NULL;

-- Check Invalid dates

SELECT 
*
FROM bronze.crm_sales_details
WHERE sls_order_dt <= 0 OR sls_order_dt IS NULL;

SELECT 
*
FROM bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_ship_dt > sls_due_dt;

-- Checking correctness of data
-- According to business rules :
-- 1) Sales = Quantity * Price
-- 2) Negative numbers, zeroes and NULL's are not allowed

SELECT 
DISTINCT
sls_sales,
sls_quantity,
sls_price

FROM bronze.crm_sales_details
WHERE 
sls_sales != sls_quantity * sls_price
OR
sls_sales IS NULL
OR
sls_quantity IS NULL
OR
sls_price IS NULL
OR
sls_sales <= 0
OR
sls_quantity <= 0
OR
sls_price <= 0
ORDER BY sls_sales NULLS FIRST, sls_quantity NULLS FIRST, sls_price NULLS FIRST;


-- DROP table if exists create table according to the schema and insert clean data.
DROP TABLE IF EXISTS silver.crm_sales_details;

CREATE TABLE silver.crm_sales_details(
	sls_ord_num 			TEXT,
	sls_prd_key				TEXT,
	sls_cust_id				INT,
	sls_order_dt			DATE,
	sls_ship_dt 			DATE,
	sls_due_dt				DATE,
	sls_sales				INT,
	sls_quantity			INT,
	sls_price				INT,
	dwh_create_date         TIMESTAMP DEFAULT NOW()
);

INSERT INTO silver.crm_sales_details(
sls_ord_num,
sls_prd_key,
sls_cust_id,
sls_order_dt,
sls_ship_dt,
sls_due_dt,
sls_sales,
sls_quantity,
sls_price
)

SELECT
sls_ord_num,
sls_prd_key,
sls_cust_id,
CASE
WHEN sls_order_dt = 0 OR LENGTH(CAST(sls_order_dt AS TEXT))<>8 THEN NULL
ELSE CAST(CAST(sls_order_dt AS TEXT) AS DATE)
END AS sls_order_dt,
CASE
WHEN sls_ship_dt = 0 OR LENGTH(CAST(sls_ship_dt AS TEXT))<>8 THEN NULL
ELSE CAST(CAST(sls_ship_dt AS TEXT) AS DATE)
END AS sls_ship_dt,
CASE
WHEN sls_due_dt = 0 OR LENGTH(CAST(sls_due_dt AS TEXT))<>8 THEN NULL
ELSE CAST(CAST(sls_due_dt AS TEXT) AS DATE)
END AS sls_due_dt,
CASE
WHEN sls_sales IS NULL OR sls_sales <= 0 OR sls_sales != sls_quantity * ABS(sls_price)
THEN sls_quantity * ABS(sls_price)
ELSE sls_sales
END AS sls_sales,
sls_quantity,
CASE
WHEN sls_price IS NULL OR sls_price <= 0 
THEN sls_sales / NULLIF(sls_quantity, 0)
ELSE sls_price
END AS sls_price
FROM bronze.crm_sales_details;

SELECT *
FROM silver.crm_sales_details;
